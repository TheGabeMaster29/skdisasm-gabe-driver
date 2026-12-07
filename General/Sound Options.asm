; ---------------------------------------------------------------------------
; Game Options / Sound Options — S3&K / Complete only.
;
; OPEN PATH: byte-identical to tip 1cf4448 / current master through
; Pal_FadeFromBlack and the stock Plane A draw. Redesign starts only after
; one stable VInt_16 frame (GameOptions_StartRedesign). Do not call redesign
; BuildPlane/Draw during fade or art load — that rebroke open in 5b884f6.
;
; Redesign: no top titles; Back under last option; in-place page swaps;
; Sound Driver without FM1–5 / DAC / PSG / UVB; soft-RAM kits only.
; ---------------------------------------------------------------------------

SoundOpt_UVB = 4
SoundOpt_SoundTest = 5
SoundOpt_Back = 6
SoundOpt_Rows = 7
SoundOpt_LabelCol = 10
SoundOpt_ValueCol = 28
SoundOpt_UVBNameLen = 7
; Label column through the last UVB letter. 22 covered the sound-test
; value only, so "Default"'s "ult" stayed on screen and never highlighted.
SoundOpt_RowWidth = SoundOpt_ValueCol+SoundOpt_UVBNameLen-SoundOpt_LabelCol

SoundOptions:
		; Title_screen_option survives a soft reset. 1 PLAYER and
		; Competition stay, matching a reset on level select. SOUND and
		; Sound Test come back on 1 PLAYER. Highlighting SOUND on the
		; title still keeps it: this runs only once the menu is open.
		move.b	(Title_screen_option).w,d0
		cmpi.b	#2,d0
		blo.s	.keeptitle
		clr.b	(Title_screen_option).w

.keeptitle:
		cmpi.b	#1,(Sound_options_source).w
		beq.w	SoundOptions_FromLevel
		jsr	(Pal_FadeToBlack).l
		; The title theme is still fading. A long stretch with interrupts
		; masked freezes that fade. A blank VInt only runs the sound driver,
		; so the art load can leave interrupts on, the same way the level
		; select handoff avoids stalling the song.
		clr.b	(V_int_routine).w
		move.w	(VDP_reg_1_command).w,d0
		andi.b	#$BF,d0
		move.w	d0,(VDP_control_port).l
		jsr	(Clear_DisplayData).l
		lea	(VDP_control_port).l,a6
		move.w	#$8004,(a6)
		move.w	#$8230,(a6)
		move.w	#$8407,(a6)
		move.w	#$8700,(a6)
		move.w	#$8C81,(a6)
		move.w	#$8F02,(a6)
		move.w	#$9001,(a6)
		move.w	#$8B00,(a6)
		clearRAM	Sprite_table_input,(Sprite_table_input_end-Sprite_table_input)
		clearRAM	Object_RAM,(Object_RAM_end2-Object_RAM)
		clr.w	(DMA_queue).w
		move.l	#DMA_queue,(DMA_queue_slot).w
		move.l	#vdpComm(tiles_to_bytes($010),VRAM,WRITE),(VDP_control_port).l
		lea	(ArtNem_S22POptions).l,a0
		jsr	(Nem_Decomp).l
		lea	(RAM_start).l,a1
		lea	(MapEni_S22POptions).l,a0
		move.w	#make_art_tile($000,3,0),d0
		jsr	(Eni_Decomp).l
		lea	(RAM_start).l,a1
		move.l	#vdpComm(VRAM_Plane_B_Name_Table,VRAM,WRITE),d0
		moveq	#40-1,d1
		moveq	#28-1,d2
		jsr	(Plane_Map_To_VRAM).l
		bsr.w	SoundOptions_BuildPlane
		clr.w	(Anim_Counters).w
		lea	(AniPLC_SONICMILES).l,a2
		jsr	(AnimateTiles_DoAniPLC).l
		moveq	#PalID_S2Menu,d0
		jsr	(LoadPalette).l
		lea	(Normal_palette_line_3).w,a1
		lea	(Target_palette_line_3).w,a2
		moveq	#bytesToLcnt($20),d1

.saveline3:
		move.l	(a1),(a2)+
		clr.l	(a1)+
		dbf	d1,.saveline3
		move	#$2700,sr
		moveq	#palette_line_0,d3
		bsr.w	SoundOptions_DrawAll
		move.w	#palette_line_3,d3
		bsr.w	SoundOptions_DrawSelected
		move	#$2300,sr
		move.b	#VInt_ID_16,(V_int_routine).w
		jsr	(Wait_VSync).l
		move.w	(VDP_reg_1_command).w,d0
		ori.b	#$40,d0
		move.w	d0,(VDP_control_port).l
		jsr	(Pal_FadeFromBlack).l
		bra.w	GameOptions_StartRedesign
; ---------------------------------------------------------------------------
; Level select already has this font and background. Only the name table
; changes, so the song is not stopped for another art decompress.

SoundOptions_FromLevel:
		jsr	(Pal_FadeToBlack).l
		bsr.w	SoundOptions_BuildPlane
		move	#$2700,sr
		moveq	#palette_line_0,d3
		bsr.w	SoundOptions_DrawAll
		move.w	#palette_line_3,d3
		bsr.w	SoundOptions_DrawSelected
		move	#$2300,sr
		jsr	(Pal_FadeFromBlack).l
		bra.w	GameOptions_StartRedesign

; Stock Main kept for the 1cf4448 open shape; live menu uses GameOptions_Main.
SoundOptions_Main:
		move.b	#VInt_ID_16,(V_int_routine).w
		jsr	(Wait_VSync).l
		bsr.w	SoundOptions_Controls
		move.b	(Ctrl_1_pressed).w,d0
		btst	#button_start,d0
		beq.s	.checkb
		cmpi.b	#SoundOpt_Back,(Sound_options_cursor).w
		beq.w	SoundOptions_Exit

.checkb:
		btst	#button_B,d0
		beq.s	SoundOptions_Draw
		cmpi.b	#SoundOpt_SoundTest,(Sound_options_cursor).w
		beq.s	SoundOptions_Draw
		bra.w	SoundOptions_Exit

SoundOptions_Draw:
		move	#$2700,sr
		bsr.w	SoundOptions_StampValues
		moveq	#palette_line_0,d3
		bsr.w	SoundOptions_DrawAll
		move.w	#palette_line_3,d3
		bsr.w	SoundOptions_DrawSelected
		move	#$2300,sr
		lea	(AniPLC_SONICMILES).l,a2
		jsr	(AnimateTiles_DoAniPLC).l
		bra.w	SoundOptions_Main
; ---------------------------------------------------------------------------

SoundOptions_Exit:
		jsr	(DriverOptions_Save).l
		cmpi.b	#1,(Sound_options_source).w
		bne.s	.sega
		move.b	#2,(Sound_options_source).w
		move.b	#GameMode_LevelSelect,(Game_mode).w
		rts
; ---------------------------------------------------------------------------

.sega:
		clr.b	(Title_screen_option).w		; title menu comes back on 1 PLAYER
		move.b	#GameMode_SegaScreen,(Game_mode).w
		rts

; =============== S U B R O U T I N E =======================================


SoundOptions_BuildPlane:
		lea	(RAM_start).l,a3
		move.w	#bytesToWcnt($28*$1C*2),d1

.clear:
		clr.w	(a3)+
		dbf	d1,.clear
		lea	(SoundOptions_Text).l,a1
		lea	(SoundOptions_Lines).l,a2
		moveq	#SoundOpt_Rows-1,d1

.writename:
		moveq	#0,d0
		move.b	(a2)+,d0
		mulu.w	#40*2,d0
		addi.w	#SoundOpt_LabelCol*2,d0
		lea	(RAM_start).l,a3
		lea	(a3,d0.w),a3
		moveq	#0,d2
		move.b	(a1)+,d2

.writechar:
		moveq	#0,d0
		move.b	(a1)+,d0
		move.w	d0,(a3)+
		dbf	d2,.writechar
		dbf	d1,.writename
		bsr.w	SoundOptions_StampValues
		move	#$2700,sr
		lea	(RAM_start).l,a1
		move.l	#vdpComm(VRAM_Plane_A_Name_Table,VRAM,WRITE),d0
		moveq	#40-1,d1
		moveq	#28-1,d2
		jsr	(Plane_Map_To_VRAM).l
		move	#$2300,sr
		rts
; End of function SoundOptions_BuildPlane

; =============== S U B R O U T I N E =======================================


SoundOptions_Controls:
		move.b	(Ctrl_1_pressed).w,d1
		andi.b	#button_up_mask|button_down_mask,d1
		bne.s	.move
		subq.w	#1,(Level_select_repeat).w
		bpl.w	SoundOptions_Adjust

.move:
		move.w	#$B,(Level_select_repeat).w
		move.b	(Ctrl_1).w,d1
		andi.b	#button_up_mask|button_down_mask,d1
		beq.w	SoundOptions_Adjust
		moveq	#0,d0
		move.b	(Sound_options_cursor).w,d0
		btst	#button_up,d1
		beq.s	.down
		subq.b	#1,d0
		bcc.s	.down
		moveq	#SoundOpt_Rows-1,d0

.down:
		btst	#button_down,d1
		beq.s	.store
		addq.b	#1,d0
		cmpi.b	#SoundOpt_Rows,d0
		blo.s	.store
		moveq	#0,d0

.store:
		move.b	d0,(Sound_options_cursor).w
		rts
; End of function SoundOptions_Controls

; ---------------------------------------------------------------------------

SoundOptions_Adjust:
		moveq	#0,d0
		move.b	(Sound_options_cursor).w,d0
		cmpi.b	#SoundOpt_SoundTest,d0
		beq.w	SoundOptions_SoundTest
		cmpi.b	#SoundOpt_Back,d0
		beq.s	SoundOptions_AdjustDone
		cmpi.b	#SoundOpt_UVB,d0
		beq.w	SoundOptions_UVB
		tst.b	d0
		beq.s	SoundOptions_Kit
		lea	(Clone_Driver_RAM+SMPS_RAM.v_smps_no_attack).w,a1
		cmpi.b	#1,d0
		beq.s	SoundOptions_Flip
		lea	(Clone_Driver_RAM+SMPS_RAM.v_smps_delay_frame).w,a1
		cmpi.b	#2,d0
		beq.s	SoundOptions_Flip
		lea	(Clone_Driver_RAM+SMPS_RAM.v_smps_ch_enable+6).w,a1
		bra.s	SoundOptions_Flip

SoundOptions_AdjustDone:
		rts
; ---------------------------------------------------------------------------

SoundOptions_UVB:
		move.b	(Ctrl_1_pressed).w,d1
		andi.b	#button_left_mask|button_right_mask,d1
		beq.s	.done
		moveq	#0,d0
		move.b	(UVB_Setting).w,d0
		cmpi.b	#UVB_Opt__Last,d0
		bls.s	.known
		moveq	#UVB_Opt_Default,d0

.known:
		btst	#button_left,d1
		beq.s	.right
		subq.b	#1,d0
		bcc.s	.right
		moveq	#UVB_Opt__Last,d0

.right:
		btst	#button_right,d1
		beq.s	.store
		addq.b	#1,d0
		cmpi.b	#UVB_Opt__Last+1,d0
		blo.s	.store
		moveq	#0,d0

.store:
		move.b	d0,(UVB_Setting).w

.done:
		rts
; ---------------------------------------------------------------------------

SoundOptions_Flip:
		move.b	(Ctrl_1_pressed).w,d1
		andi.b	#button_left_mask|button_right_mask,d1
		beq.s	.done
		eori.b	#1,(a1)

.done:
		rts
; ---------------------------------------------------------------------------

SoundOptions_Kit:
		move.b	(Ctrl_1_pressed).w,d1
		andi.b	#button_left_mask|button_right_mask,d1
		beq.s	.done
		moveq	#0,d0
		move.b	(DAC_DrumKit).w,d0
		cmpi.b	#DACKit__Last,d0
		bls.s	.known
		moveq	#DACKit_S3K,d0

.known:
		btst	#button_left,d1
		beq.s	.right
		move.b	DrumKit_Prev(pc,d0.w),d0

.right:
		btst	#button_right,d1
		beq.s	.store
		move.b	DrumKit_Next(pc,d0.w),d0

.store:
		move.b	d0,(DAC_DrumKit).w

.done:
		rts
; ---------------------------------------------------------------------------
; Right: S1P -> S2 -> S3K -> S1P. Indexed by the current kit id.
DrumKit_Next:
		dc.b	DACKit_S1P	; S3K
		dc.b	DACKit_S3K	; S2
		dc.b	DACKit_S12	; S1P
		even
DrumKit_Prev:
		dc.b	DACKit_S12	; S3K
		dc.b	DACKit_S1P	; S2
		dc.b	DACKit_S3K	; S1P
		even
; ---------------------------------------------------------------------------
; Same controls as the level select sound test, plus B stepping the high
; digit down. The id is not written to SRAM.

SoundOptions_SoundTest:
		move.w	(Sound_test_sound).w,d0
		move.b	(Ctrl_1_pressed).w,d1
		btst	#button_left,d1
		beq.s	.right
		subq.b	#1,d0
		bcc.s	.right
		moveq	#0,d0

.right:
		btst	#button_right,d1
		beq.s	.a
		addq.b	#1,d0
		cmpi.w	#$100,d0
		blo.s	.a
		moveq	#0,d0

.a:
		btst	#button_A,d1
		beq.s	.b
		addi.b	#$10,d0
		andi.b	#$FF,d0

.b:
		btst	#button_B,d1
		beq.s	.store
		subi.b	#$10,d0
		andi.b	#$FF,d0

.store:
		move.w	d0,(Sound_test_sound).w
		btst	#button_C,d1
		beq.s	.done
		move.w	(Sound_test_sound).w,d0
		jsr	(Play_Music).l

.done:
		rts

; =============== S U B R O U T I N E =======================================


SoundOptions_StampValues:
		moveq	#0,d0
		move.b	(DAC_DrumKit).w,d0
		cmpi.b	#DACKit__Last,d0
		bls.s	.kitok
		moveq	#0,d0

.kitok:
		bsr.w	SoundOptions_NameOff
		lea	(DrumKit_Names).l,a0
		lea	(a0,d0.w),a0
		moveq	#0,d0
		bsr.w	SoundOptions_ValueAt
		bsr.w	SoundOptions_Copy3
		moveq	#0,d0
		move.b	(Clone_Driver_RAM+SMPS_RAM.v_smps_no_attack).w,d0
		andi.b	#1,d0
		bsr.w	SoundOptions_NameOff
		lea	(OnOff_Names).l,a0
		lea	(a0,d0.w),a0
		moveq	#1,d0
		bsr.w	SoundOptions_ValueAt
		bsr.w	SoundOptions_Copy3
		moveq	#0,d0
		move.b	(Clone_Driver_RAM+SMPS_RAM.v_smps_delay_frame).w,d0
		andi.b	#1,d0
		bsr.w	SoundOptions_NameOff
		lea	(OnOff_Names).l,a0
		lea	(a0,d0.w),a0
		moveq	#2,d0
		bsr.w	SoundOptions_ValueAt
		bsr.w	SoundOptions_Copy3
		moveq	#0,d0
		move.b	(Clone_Driver_RAM+SMPS_RAM.v_smps_ch_enable+6).w,d0
		andi.b	#1,d0
		bsr.w	SoundOptions_NameOff
		lea	(OnOff_Names).l,a0
		lea	(a0,d0.w),a0
		moveq	#3,d0
		bsr.w	SoundOptions_ValueAt
		bsr.w	SoundOptions_Copy3
		moveq	#0,d0
		move.b	(UVB_Setting).w,d0
		cmpi.b	#UVB_Opt__Last,d0
		bls.s	.uvbok
		moveq	#UVB_Opt_Default,d0

.uvbok:
		mulu.w	#SoundOpt_UVBNameLen,d0
		lea	(UVB_Names).l,a0
		lea	(a0,d0.w),a0
		moveq	#SoundOpt_UVB,d0
		bsr.w	SoundOptions_ValueAt
		bsr.w	SoundOptions_CopyUVB
		moveq	#SoundOpt_SoundTest,d0
		bsr.w	SoundOptions_ValueAt
		moveq	#0,d0
		move.b	(SoundOpt_Star).l,d0
		move.w	d0,(a1)+
		move.w	(Sound_test_sound).w,d2
		move.b	d2,d0
		lsr.b	#4,d0
		bsr.w	SoundOptions_HexDigit
		move.b	d2,d0
		bsr.w	SoundOptions_HexDigit
		moveq	#0,d0
		move.b	(SoundOpt_Star).l,d0
		move.w	d0,(a1)
		rts
; End of function SoundOptions_StampValues

; ---------------------------------------------------------------------------

SoundOptions_NameOff:
		move.w	d0,d1
		add.w	d0,d0
		add.w	d1,d0
		rts

; d0 = row. Returns a1 at the value column.
SoundOptions_ValueAt:
		lea	(SoundOptions_Lines).l,a2
		move.b	(a2,d0.w),d0
		andi.w	#$FF,d0
		mulu.w	#40*2,d0
		addi.w	#SoundOpt_ValueCol*2,d0
		lea	(RAM_start).l,a1
		lea	(a1,d0.w),a1
		rts

SoundOptions_Copy3:
		moveq	#3-1,d1

.char:
		moveq	#0,d0
		move.b	(a0)+,d0
		move.w	d0,(a1)+
		dbf	d1,.char
		rts

SoundOptions_CopyUVB:
		moveq	#SoundOpt_UVBNameLen-1,d1

.char:
		moveq	#0,d0
		move.b	(a0)+,d0
		move.w	d0,(a1)+
		dbf	d1,.char
		rts

SoundOptions_HexDigit:
		andi.w	#$F,d0
		cmpi.b	#$A,d0
		blo.s	.digit
		addi.b	#4,d0

.digit:
		addi.b	#$10,d0
		move.w	d0,(a1)+
		rts

; =============== S U B R O U T I N E =======================================


SoundOptions_DrawAll:
		lea	(SoundOptions_Lines).l,a2
		moveq	#SoundOpt_Rows-1,d5

.row:
		moveq	#0,d4
		move.b	(a2)+,d4
		bsr.w	SoundOptions_DrawRow
		dbf	d5,.row
		rts
; End of function SoundOptions_DrawAll


; =============== S U B R O U T I N E =======================================


SoundOptions_DrawSelected:
		moveq	#0,d0
		move.b	(Sound_options_cursor).w,d0
		moveq	#0,d4
		lea	(SoundOptions_Lines).l,a2
		move.b	(a2,d0.w),d4

; d3 = palette to add. d4 = nametable line.
SoundOptions_DrawRow:
		move.w	d4,d0
		mulu.w	#40*2,d0
		addi.w	#SoundOpt_LabelCol*2,d0
		lea	(RAM_start).l,a1
		lea	(a1,d0.w),a1
		move.w	d4,d0
		lsl.w	#7,d0
		addi.w	#SoundOpt_LabelCol*2,d0
		addi.w	#VRAM_Plane_A_Name_Table,d0
		lsl.l	#2,d0
		lsr.w	#2,d0
		ori.w	#vdpComm($0000,VRAM,WRITE)>>16,d0
		swap	d0
		move.l	d0,(VDP_control_port).l
		lea	(VDP_data_port).l,a6
		moveq	#SoundOpt_RowWidth-1,d2

.cell:
		move.w	(a1)+,d0
		add.w	d3,d0
		move.w	d0,(a6)
		dbf	d2,.cell
		rts
; End of function SoundOptions_DrawRow

; ---------------------------------------------------------------------------
SoundOptions_Lines:
		dc.b	8,10,12,14,16,18,20
		even
SoundOptions_Text:
		levselstr "DRUM KIT"
		levselstr "Z80 No Attack"
		levselstr "Delay First Frame"
		levselstr "ENABLE FM6"
		levselstr "UVB"
		levselstr "SOUND TEST"
		levselstr "BACK"
	save
	codepage LEVELSELECT
; The level select font has no slash and no plus.
DrumKit_Names:
		dc.b "S3K"
		dc.b "S2 "
		dc.b "S1P"
OnOff_Names:
		dc.b "OFF"
		dc.b "ON "
; Fixed 7-character values for the UVB row (Origins, 1103, Retail, Default).
UVB_Names:
		dc.b "Origins"
		dc.b "1103   "
		dc.b "Retail "
		dc.b "Default"
SoundOpt_Star:
		dc.b "*"
	restore
	even

; ===========================================================================
; Redesign — entered only from GameOptions_StartRedesign after stock open.
; ===========================================================================

GOPage_Home = 0
GOPage_Music = 1
GOPage_Driver = 2
GOPage_Campaign = 3
GOPage_Twop = 4
GOPage_Common = 5

GOHome_Gameplay = 0
GOHome_Music = 1
GOHome_SFX = 2
GOHome_Driver = 3
GOHome_Test = 4
GOHome_Back = 5
GOHome_Rows = 6

GOMusic_Campaign = 0
GOMusic_Twop = 1
GOMusic_Common = 2
GOMusic_Test = 3
GOMusic_Back = 4
GOMusic_Rows = 5

GODriver_FM6 = 0
GODriver_NoAttack = 1
GODriver_Delay = 2
GODriver_Test = 3
GODriver_Back = 4
GODriver_Rows = 5

GOFocus_Picker = 0
GOFocus_Version = 1
GOFocus_Kit = 2
GOFocus_Back = 3
GOFocus_Count = 4

GOCampaign_Count = 24
GOTwop_Count = 5

; Stock open already faded in. One VInt_16 frame, then in-place redesign plane.
GameOptions_StartRedesign:
		move.b	#VInt_ID_16,(V_int_routine).w
		jsr	(Wait_VSync).l
		clr.b	(Game_options_page).w
		clr.b	(Sound_options_cursor).w
		clr.b	(Game_options_index).w
		move.b	#1,(Game_options_remembered_act).w
		bsr.w	GameOptions_InitSongKits
		bsr.w	GameOptions_BuildPlane
		move	#$2700,sr
		moveq	#palette_line_0,d3
		bsr.w	GameOptions_DrawAll
		move.w	#palette_line_3,d3
		bsr.w	GameOptions_DrawSelected
		move	#$2300,sr

GameOptions_Main:
		move.b	#VInt_ID_16,(V_int_routine).w
		jsr	(Wait_VSync).l
		bsr.w	GameOptions_Controls
		tst.b	d0
		beq.s	GameOptions_Draw
		cmpi.b	#2,d0
		beq.w	SoundOptions_Exit
		clr.b	(Sound_options_cursor).w
		bsr.w	GameOptions_BuildPlane

GameOptions_Draw:
		move	#$2700,sr
		bsr.w	GameOptions_StampValues
		moveq	#palette_line_0,d3
		bsr.w	GameOptions_DrawAll
		move.w	#palette_line_3,d3
		bsr.w	GameOptions_DrawSelected
		move	#$2300,sr
		lea	(AniPLC_SONICMILES).l,a2
		jsr	(AnimateTiles_DoAniPLC).l
		bra.w	GameOptions_Main

GameOptions_InitSongKits:
		lea	(Song_Kit_Table).w,a1
		moveq	#SongKit_Count-1,d1
		moveq	#0,d2
.check:
		move.b	(a1,d2.w),d0
		cmpi.b	#DACKit__Last,d0
		bhi.s	.fill
		addq.w	#1,d2
		dbf	d1,.check
		rts
.fill:
		moveq	#0,d0
		move.b	(DAC_DrumKit).w,d0
		cmpi.b	#DACKit__Last,d0
		bls.s	.kitok
		moveq	#DACKit_S3K,d0
.kitok:
		lea	(Song_Kit_Table).w,a1
		moveq	#SongKit_Count-1,d1
.fillloop:
		move.b	d0,(a1)+
		dbf	d1,.fillloop
		rts

GameOptions_ClampPage:
		moveq	#0,d0
		move.b	(Game_options_page).w,d0
		cmpi.b	#GOPage_Common,d0
		bls.s	.ok
		clr.b	(Game_options_page).w
		moveq	#0,d0
.ok:
		rts

GameOptions_BuildPlane:
		lea	(RAM_start).l,a3
		move.w	#bytesToWcnt($28*$1C*2),d1
.clear:
		clr.w	(a3)+
		dbf	d1,.clear
		bsr.w	GameOptions_ClampPage
		add.w	d0,d0
		move.w	GameOptions_BuildJump(pc,d0.w),d0
		jsr	GameOptions_BuildJump(pc,d0.w)
		bsr.w	GameOptions_StampValues
		move	#$2700,sr
		lea	(RAM_start).l,a1
		move.l	#vdpComm(VRAM_Plane_A_Name_Table,VRAM,WRITE),d0
		moveq	#40-1,d1
		moveq	#28-1,d2
		jsr	(Plane_Map_To_VRAM).l
		move	#$2300,sr
		rts

GameOptions_BuildJump:
		dc.w	GameOptions_BuildHome-GameOptions_BuildJump
		dc.w	GameOptions_BuildMusic-GameOptions_BuildJump
		dc.w	GameOptions_BuildDriver-GameOptions_BuildJump
		dc.w	GameOptions_BuildPicker-GameOptions_BuildJump
		dc.w	GameOptions_BuildPicker-GameOptions_BuildJump
		dc.w	GameOptions_BuildCommon-GameOptions_BuildJump

GameOptions_BuildHome:
		lea	(GameOptions_HomeText).l,a1
		lea	(GameOptions_HomeLines).l,a2
		moveq	#GOHome_Rows-1,d1
		bra.w	GameOptions_WriteList

GameOptions_BuildMusic:
		lea	(GameOptions_MusicText).l,a1
		lea	(GameOptions_MusicLines).l,a2
		moveq	#GOMusic_Rows-1,d1
		bra.w	GameOptions_WriteList

GameOptions_BuildDriver:
		lea	(GameOptions_DriverText).l,a1
		lea	(GameOptions_DriverLines).l,a2
		moveq	#GODriver_Rows-1,d1
		bra.w	GameOptions_WriteList

GameOptions_BuildCommon:
		lea	(GameOptions_CommonHint).l,a1
		moveq	#8,d4
		bsr.w	GameOptions_WriteCentered
		lea	(GameOptions_BackOnly).l,a1
		lea	(GameOptions_BackLine).l,a2
		moveq	#0,d1
		bra.w	GameOptions_WriteList

GameOptions_BuildPicker:
		lea	(GameOptions_ChooseLabel).l,a1
		moveq	#6,d4
		bsr.w	GameOptions_WriteCentered
		lea	(GameOptions_PickerRows).l,a1
		lea	(GameOptions_PickerLines).l,a2
		moveq	#2-1,d1
		bsr.w	GameOptions_WriteList
		lea	(GameOptions_BackOnly).l,a1
		lea	(GameOptions_PickerBackLine).l,a2
		moveq	#0,d1
		bra.w	GameOptions_WriteList

GameOptions_WriteList:
.writename:
		moveq	#0,d0
		move.b	(a2)+,d0
		mulu.w	#40*2,d0
		addi.w	#SoundOpt_LabelCol*2,d0
		lea	(RAM_start).l,a3
		lea	(a3,d0.w),a3
		moveq	#0,d2
		move.b	(a1)+,d2
.writechar:
		moveq	#0,d0
		move.b	(a1)+,d0
		move.w	d0,(a3)+
		dbf	d2,.writechar
		dbf	d1,.writename
		rts

GameOptions_WriteCentered:
		moveq	#0,d2
		move.b	(a1)+,d2
		move.w	d2,d0
		addq.w	#1,d0
		move.w	#40,d1
		sub.w	d0,d1
		lsr.w	#1,d1
		move.w	d4,d0
		mulu.w	#40*2,d0
		add.w	d1,d1
		add.w	d1,d0
		lea	(RAM_start).l,a3
		lea	(a3,d0.w),a3
.wc:
		moveq	#0,d0
		move.b	(a1)+,d0
		move.w	d0,(a3)+
		dbf	d2,.wc
		rts

; d0: 0 stay, 1 page swap, 2 exit
GameOptions_Controls:
		bsr.w	GameOptions_ClampPage
		add.w	d0,d0
		move.w	GameOptions_CtrlJump(pc,d0.w),d0
		jmp	GameOptions_CtrlJump(pc,d0.w)

GameOptions_CtrlJump:
		dc.w	GameOptions_CtrlHome-GameOptions_CtrlJump
		dc.w	GameOptions_CtrlMusic-GameOptions_CtrlJump
		dc.w	GameOptions_CtrlDriver-GameOptions_CtrlJump
		dc.w	GameOptions_CtrlPicker-GameOptions_CtrlJump
		dc.w	GameOptions_CtrlPicker-GameOptions_CtrlJump
		dc.w	GameOptions_CtrlCommon-GameOptions_CtrlJump

GameOptions_MoveCursor:
		move.b	(Ctrl_1_pressed).w,d1
		andi.b	#button_up_mask|button_down_mask,d1
		bne.s	.move
		subq.w	#1,(Level_select_repeat).w
		bpl.s	.done
.move:
		move.w	#$B,(Level_select_repeat).w
		move.b	(Ctrl_1).w,d1
		andi.b	#button_up_mask|button_down_mask,d1
		beq.s	.done
		moveq	#0,d0
		move.b	(Sound_options_cursor).w,d0
		btst	#button_up,d1
		beq.s	.down
		subq.b	#1,d0
		bcc.s	.down
		move.b	d2,d0
		subq.b	#1,d0
.down:
		btst	#button_down,d1
		beq.s	.store
		addq.b	#1,d0
		cmp.b	d2,d0
		blo.s	.store
		moveq	#0,d0
.store:
		move.b	d0,(Sound_options_cursor).w
.done:
		rts

GameOptions_CtrlHome:
		moveq	#GOHome_Rows,d2
		bsr.w	GameOptions_MoveCursor
		move.b	(Ctrl_1_pressed).w,d1
		moveq	#0,d0
		move.b	(Sound_options_cursor).w,d0
		cmpi.b	#GOHome_Test,d0
		beq.s	.homeTest
		cmpi.b	#GOHome_Back,d0
		beq.s	.homeBack
		btst	#button_B,d1
		beq.s	.open
		moveq	#2,d0
		rts
.open:
		move.b	d1,d3
		andi.b	#button_A_mask|button_start_mask,d3
		beq.s	.none
		cmpi.b	#GOHome_Music,d0
		bne.s	.drv
		move.b	#GOPage_Music,(Game_options_page).w
		moveq	#1,d0
		rts
.drv:
		cmpi.b	#GOHome_Driver,d0
		bne.s	.none
		move.b	#GOPage_Driver,(Game_options_page).w
		moveq	#1,d0
		rts
.homeTest:
		btst	#button_start,d1
		beq.s	.testadj
		moveq	#2,d0
		rts
.testadj:
		bsr.w	SoundOptions_SoundTest
.none:
		moveq	#0,d0
		rts
.homeBack:
		move.b	d1,d3
		andi.b	#button_A_mask|button_B_mask|button_start_mask,d3
		beq.s	.none
		moveq	#2,d0
		rts

GameOptions_CtrlMusic:
		moveq	#GOMusic_Rows,d2
		bsr.w	GameOptions_MoveCursor
		move.b	(Ctrl_1_pressed).w,d1
		moveq	#0,d0
		move.b	(Sound_options_cursor).w,d0
		cmpi.b	#GOMusic_Test,d0
		beq.s	.musTest
		cmpi.b	#GOMusic_Back,d0
		beq.s	.musBack
		btst	#button_B,d1
		beq.s	.open
		move.b	#GOPage_Home,(Game_options_page).w
		moveq	#1,d0
		rts
.open:
		move.b	d1,d3
		andi.b	#button_A_mask|button_start_mask,d3
		beq.s	.none
		cmpi.b	#GOMusic_Campaign,d0
		bne.s	.twop
		clr.b	(Game_options_index).w
		move.b	#GOPage_Campaign,(Game_options_page).w
		moveq	#1,d0
		rts
.twop:
		cmpi.b	#GOMusic_Twop,d0
		bne.s	.common
		clr.b	(Game_options_index).w
		move.b	#GOPage_Twop,(Game_options_page).w
		moveq	#1,d0
		rts
.common:
		cmpi.b	#GOMusic_Common,d0
		bne.s	.none
		move.b	#GOPage_Common,(Game_options_page).w
		moveq	#1,d0
		rts
.musTest:
		btst	#button_start,d1
		beq.s	.testadj
		move.b	#GOPage_Home,(Game_options_page).w
		moveq	#1,d0
		rts
.testadj:
		bsr.w	SoundOptions_SoundTest
.none:
		moveq	#0,d0
		rts
.musBack:
		move.b	d1,d3
		andi.b	#button_A_mask|button_B_mask|button_start_mask,d3
		beq.s	.none
		move.b	#GOPage_Home,(Game_options_page).w
		moveq	#1,d0
		rts

GameOptions_CtrlDriver:
		moveq	#GODriver_Rows,d2
		bsr.w	GameOptions_MoveCursor
		move.b	(Ctrl_1_pressed).w,d1
		btst	#button_start,d1
		beq.s	.notstart
		bsr.w	GameOptions_SaveDriver
		move.b	#GOPage_Home,(Game_options_page).w
		moveq	#1,d0
		rts
.notstart:
		moveq	#0,d0
		move.b	(Sound_options_cursor).w,d0
		cmpi.b	#GODriver_Test,d0
		beq.s	.drvTest
		cmpi.b	#GODriver_Back,d0
		beq.s	.drvBack
		btst	#button_B,d1
		beq.s	.adj
		bsr.w	GameOptions_SaveDriver
		move.b	#GOPage_Home,(Game_options_page).w
		moveq	#1,d0
		rts
.adj:
		bsr.w	GameOptions_DriverAdjust
		moveq	#0,d0
		rts
.drvTest:
		bsr.w	SoundOptions_SoundTest
		moveq	#0,d0
		rts
.drvBack:
		move.b	d1,d3
		andi.b	#button_A_mask|button_B_mask,d3
		beq.s	.none
		bsr.w	GameOptions_SaveDriver
		move.b	#GOPage_Home,(Game_options_page).w
		moveq	#1,d0
		rts
.none:
		moveq	#0,d0
		rts

GameOptions_SaveDriver:
		bsr.w	GameOptions_SyncActiveKit
		jmp	(DriverOptions_Save).l

GameOptions_DriverAdjust:
		move.b	(Ctrl_1_pressed).w,d1
		andi.b	#button_left_mask|button_right_mask,d1
		beq.s	.done
		moveq	#0,d0
		move.b	(Sound_options_cursor).w,d0
		cmpi.b	#GODriver_FM6,d0
		beq.s	.fm6
		cmpi.b	#GODriver_NoAttack,d0
		beq.s	.noatk
		cmpi.b	#GODriver_Delay,d0
		beq.s	.delay
.done:
		rts
.fm6:
		eori.b	#1,(Clone_Driver_RAM+SMPS_RAM.v_smps_ch_enable+6).w
		rts
.noatk:
		eori.b	#1,(Clone_Driver_RAM+SMPS_RAM.v_smps_no_attack).w
		rts
.delay:
		eori.b	#1,(Clone_Driver_RAM+SMPS_RAM.v_smps_delay_frame).w
		rts

GameOptions_CtrlCommon:
		move.b	(Ctrl_1_pressed).w,d1
		andi.b	#button_A_mask|button_B_mask|button_start_mask,d1
		beq.s	.none
		move.b	#GOPage_Music,(Game_options_page).w
		moveq	#1,d0
		rts
.none:
		moveq	#0,d0
		rts

GameOptions_CtrlPicker:
		moveq	#GOFocus_Count,d2
		bsr.w	GameOptions_MoveCursor
		move.b	(Ctrl_1_pressed).w,d1
		moveq	#0,d0
		move.b	(Sound_options_cursor).w,d0
		cmpi.b	#GOFocus_Back,d0
		beq.s	.back
		cmpi.b	#GOFocus_Version,d0
		beq.s	.version
		cmpi.b	#GOFocus_Kit,d0
		beq.s	.kit
		btst	#button_start,d1
		bne.s	.leaveMus
		bsr.w	GameOptions_PickerNav
		moveq	#0,d0
		rts
.version:
		btst	#button_C,d1
		bne.s	.play
		move.b	d1,d3
		andi.b	#button_B_mask|button_start_mask,d3
		bne.s	.leaveMus
		moveq	#0,d0
		rts
.kit:
		move.b	d1,d3
		andi.b	#button_left_mask|button_right_mask,d3
		beq.s	.kitbtn
		bsr.w	GameOptions_CycleKit
.kitbtn:
		btst	#button_C,d1
		bne.s	.play
		move.b	d1,d3
		andi.b	#button_B_mask|button_start_mask,d3
		bne.s	.leaveMus
		moveq	#0,d0
		rts
.back:
		move.b	d1,d3
		andi.b	#button_A_mask|button_B_mask|button_start_mask,d3
		beq.s	.none
.leaveMus:
		bsr.w	GameOptions_SavePicker
		move.b	#GOPage_Music,(Game_options_page).w
		moveq	#1,d0
		rts
.play:
		bsr.w	GameOptions_PlayLevelMusic
.none:
		moveq	#0,d0
		rts

GameOptions_SavePicker:
		bsr.w	GameOptions_SyncActiveKit
		jmp	(DriverOptions_Save).l

GameOptions_SyncActiveKit:
		bsr.w	GameOptions_CurrentKitPtr
		move.b	(a1),(DAC_DrumKit).w
		rts

GameOptions_PickerNav:
		move.b	(Ctrl_1_pressed).w,d1
		btst	#button_left,d1
		beq.s	.right
		tst.b	(Game_options_index).w
		beq.s	.right
		subq.b	#1,(Game_options_index).w
.right:
		btst	#button_right,d1
		beq.s	.ab
		moveq	#0,d0
		move.b	(Game_options_index).w,d0
		moveq	#GOCampaign_Count-1,d2
		cmpi.b	#GOPage_Twop,(Game_options_page).w
		bne.s	.cmpmax
		moveq	#GOTwop_Count-1,d2
.cmpmax:
		cmp.b	d2,d0
		bhs.s	.ab
		addq.b	#1,(Game_options_index).w
.ab:
		btst	#button_A,d1
		beq.s	.b
		moveq	#1,d3
		bsr.w	GameOptions_StepZone
.b:
		btst	#button_B,d1
		beq.s	.c
		moveq	#-1,d3
		bsr.w	GameOptions_StepZone
.c:
		btst	#button_C,d1
		beq.s	.done
		bsr.w	GameOptions_PlayLevelMusic
.done:
		rts

GameOptions_StepZone:
		cmpi.b	#GOPage_Twop,(Game_options_page).w
		beq.s	.done
		moveq	#0,d0
		move.b	(Game_options_index).w,d0
		lea	(GameOptions_CampaignZones).l,a0
		move.b	(a0,d0.w),d1
		add.b	d3,d1
		bmi.s	.done
		cmpi.b	#12,d1
		bhi.s	.done
		move.b	(Game_options_remembered_act).w,d6
		moveq	#-1,d2
		moveq	#0,d0
.find:
		cmp.b	(a0,d0.w),d1
		bne.s	.next
		tst.w	d2
		bpl.s	.havefirst
		move.w	d0,d2
.havefirst:
		lea	(GameOptions_CampaignActs).l,a1
		cmp.b	(a1,d0.w),d6
		beq.s	.got
.next:
		addq.w	#1,d0
		cmpi.w	#GOCampaign_Count,d0
		blo.s	.find
		tst.w	d2
		bmi.s	.done
		move.w	d2,d0
.got:
		move.b	d0,(Game_options_index).w
		lea	(GameOptions_CampaignActs).l,a1
		move.b	(a1,d0.w),d5
		beq.s	.done
		move.b	d5,(Game_options_remembered_act).w
.done:
		rts

GameOptions_CycleKit:
		bsr.w	GameOptions_CurrentKitPtr
		moveq	#0,d0
		move.b	(a1),d0
		cmpi.b	#DACKit__Last,d0
		bls.s	.known
		moveq	#DACKit_S3K,d0
.known:
		move.b	(Ctrl_1_pressed).w,d1
		btst	#button_left,d1
		beq.s	.right
		move.b	GameOptions_KitPrev(pc,d0.w),d0
.right:
		btst	#button_right,d1
		beq.s	.store
		move.b	GameOptions_KitNext(pc,d0.w),d0
.store:
		move.b	d0,(a1)
		move.b	d0,(DAC_DrumKit).w
		rts

; S3K → S2 → S1P → S3K (design order; stock DrumKit_Next differs).
GameOptions_KitNext:
		dc.b	DACKit_S12
		dc.b	DACKit_S1P
		dc.b	DACKit_S3K
		even
GameOptions_KitPrev:
		dc.b	DACKit_S1P
		dc.b	DACKit_S3K
		dc.b	DACKit_S12
		even

GameOptions_PlayLevelMusic:
		bsr.w	GameOptions_SyncActiveKit
		moveq	#0,d0
		move.b	(Game_options_index).w,d0
		cmpi.b	#GOPage_Twop,(Game_options_page).w
		beq.s	.twop
		lea	(GameOptions_CampaignMusic).l,a0
		move.b	(a0,d0.w),d0
		bra.s	.play
.twop:
		lea	(GameOptions_TwopMusic).l,a0
		move.b	(a0,d0.w),d0
.play:
		andi.w	#$FF,d0
		jmp	(Play_Music).l

GameOptions_CurrentKitPtr:
		moveq	#0,d0
		move.b	(Game_options_index).w,d0
		cmpi.b	#GOPage_Twop,(Game_options_page).w
		bne.s	.camp
		addi.w	#GOCampaign_Count,d0
.camp:
		lea	(Song_Kit_Table).w,a1
		lea	(a1,d0.w),a1
		rts

GameOptions_StampValues:
		moveq	#0,d0
		move.b	(Game_options_page).w,d0
		cmpi.b	#GOPage_Home,d0
		beq.s	.home
		cmpi.b	#GOPage_Music,d0
		beq.s	.music
		cmpi.b	#GOPage_Driver,d0
		beq.w	.driver
		cmpi.b	#GOPage_Campaign,d0
		beq.s	.picker
		cmpi.b	#GOPage_Twop,d0
		beq.s	.picker
		rts
.home:
		moveq	#GOHome_Test,d0
		lea	(GameOptions_HomeLines).l,a2
		bra.w	GameOptions_StampSoundTestAt
.music:
		moveq	#GOMusic_Test,d0
		lea	(GameOptions_MusicLines).l,a2
		bra.w	GameOptions_StampSoundTestAt
.picker:
		moveq	#8,d0
		mulu.w	#40*2,d0
		lea	(RAM_start).l,a3
		lea	(a3,d0.w),a3
		moveq	#40-1,d1
.clr:
		clr.w	(a3)+
		dbf	d1,.clr
		bsr.w	GameOptions_CurrentName
		moveq	#8,d4
		bsr.w	GameOptions_WriteCentered
		lea	(GameOptions_DefaultName).l,a0
		moveq	#12,d0
		bsr.w	GameOptions_ValueAtRow
		bsr.w	GameOptions_Copy7
		bsr.w	GameOptions_CurrentKitPtr
		moveq	#0,d0
		move.b	(a1),d0
		cmpi.b	#DACKit__Last,d0
		bls.s	.kitok
		moveq	#0,d0
.kitok:
		move.w	d0,d1
		add.w	d0,d0
		add.w	d1,d0
		lea	(DrumKit_Names).l,a0
		lea	(a0,d0.w),a0
		moveq	#14,d0
		bsr.w	GameOptions_ValueAtRow
		bra.w	SoundOptions_Copy3
.driver:
		move.b	(Clone_Driver_RAM+SMPS_RAM.v_smps_ch_enable+6).w,d0
		andi.b	#1,d0
		moveq	#GODriver_FM6,d5
		bsr.w	GameOptions_StampOnOffDriver
		move.b	(Clone_Driver_RAM+SMPS_RAM.v_smps_no_attack).w,d0
		andi.b	#1,d0
		moveq	#GODriver_NoAttack,d5
		bsr.w	GameOptions_StampOnOffDriver
		move.b	(Clone_Driver_RAM+SMPS_RAM.v_smps_delay_frame).w,d0
		andi.b	#1,d0
		moveq	#GODriver_Delay,d5
		bsr.w	GameOptions_StampOnOffDriver
		moveq	#GODriver_Test,d0
		lea	(GameOptions_DriverLines).l,a2
		bra.w	GameOptions_StampSoundTestAt

GameOptions_CurrentName:
		moveq	#0,d0
		move.b	(Game_options_index).w,d0
		cmpi.b	#GOPage_Twop,(Game_options_page).w
		beq.s	.twop
		add.w	d0,d0
		lea	(GameOptions_CampaignNamePtrs).l,a0
		movea.l	(a0,d0.w),a1
		rts
.twop:
		add.w	d0,d0
		lea	(GameOptions_TwopNamePtrs).l,a0
		movea.l	(a0,d0.w),a1
		rts

GameOptions_StampOnOffDriver:
		move.w	d0,d1
		add.w	d0,d0
		add.w	d1,d0
		lea	(OnOff_Names).l,a0
		lea	(a0,d0.w),a0
		move.w	d5,d0
		lea	(GameOptions_DriverLines).l,a2
		move.b	(a2,d0.w),d0
		andi.w	#$FF,d0
		bsr.w	GameOptions_ValueAtRow
		bra.w	SoundOptions_Copy3

GameOptions_StampSoundTestAt:
		move.b	(a2,d0.w),d0
		andi.w	#$FF,d0
		bsr.w	GameOptions_ValueAtRow
		moveq	#0,d0
		move.b	(SoundOpt_Star).l,d0
		move.w	d0,(a1)+
		move.w	(Sound_test_sound).w,d2
		move.b	d2,d0
		lsr.b	#4,d0
		bsr.w	SoundOptions_HexDigit
		move.b	d2,d0
		bsr.w	SoundOptions_HexDigit
		moveq	#0,d0
		move.b	(SoundOpt_Star).l,d0
		move.w	d0,(a1)
		rts

GameOptions_ValueAtRow:
		mulu.w	#40*2,d0
		addi.w	#SoundOpt_ValueCol*2,d0
		lea	(RAM_start).l,a1
		lea	(a1,d0.w),a1
		rts

GameOptions_Copy7:
		moveq	#7-1,d1
.c:
		moveq	#0,d0
		move.b	(a0)+,d0
		move.w	d0,(a1)+
		dbf	d1,.c
		rts

GameOptions_DrawAll:
		bsr.w	GameOptions_ClampPage
		cmpi.b	#GOPage_Campaign,d0
		beq.s	.picker
		cmpi.b	#GOPage_Twop,d0
		beq.s	.picker
		cmpi.b	#GOPage_Common,d0
		beq.s	.common
		lea	(GameOptions_RowCounts).l,a3
		move.b	(a3,d0.w),d5
		subq.b	#1,d5
		add.w	d0,d0
		lea	(GameOptions_LineTablePtrs).l,a0
		movea.l	(a0,d0.w),a2
.row:
		moveq	#0,d4
		move.b	(a2)+,d4
		bsr.w	SoundOptions_DrawRow
		dbf	d5,.row
		rts
.common:
		move.b	(GameOptions_BackLine).l,d4
		andi.w	#$FF,d4
		bra.w	SoundOptions_DrawRow
.picker:
		lea	(GameOptions_PickerFocusRows).l,a2
		moveq	#GOFocus_Count-1,d5
.prow:
		moveq	#0,d4
		move.b	(a2)+,d4
		bsr.w	SoundOptions_DrawRow
		dbf	d5,.prow
		rts

GameOptions_DrawSelected:
		bsr.w	GameOptions_ClampPage
		cmpi.b	#GOPage_Campaign,d0
		beq.s	.picker
		cmpi.b	#GOPage_Twop,d0
		beq.s	.picker
		cmpi.b	#GOPage_Common,d0
		beq.s	.common
		add.w	d0,d0
		lea	(GameOptions_LineTablePtrs).l,a0
		movea.l	(a0,d0.w),a2
		moveq	#0,d1
		move.b	(Sound_options_cursor).w,d1
		moveq	#0,d4
		move.b	(a2,d1.w),d4
		bra.w	SoundOptions_DrawRow
.common:
		move.b	(GameOptions_BackLine).l,d4
		andi.w	#$FF,d4
		bra.w	SoundOptions_DrawRow
.picker:
		moveq	#0,d0
		move.b	(Sound_options_cursor).w,d0
		cmpi.b	#GOFocus_Count,d0
		blo.s	.ok
		moveq	#0,d0
		move.b	d0,(Sound_options_cursor).w
.ok:
		lea	(GameOptions_PickerFocusRows).l,a0
		move.b	(a0,d0.w),d4
		andi.w	#$FF,d4
		bra.w	SoundOptions_DrawRow

GameOptions_RowCounts:
		dc.b	GOHome_Rows, GOMusic_Rows, GODriver_Rows, 0, 0, 1
		even
GameOptions_LineTablePtrs:
		dc.l	GameOptions_HomeLines
		dc.l	GameOptions_MusicLines
		dc.l	GameOptions_DriverLines
GameOptions_HomeLines:
		dc.b	8,10,12,14,16,18
GameOptions_MusicLines:
		dc.b	8,10,12,14,16
GameOptions_DriverLines:
		dc.b	8,10,12,14,16
GameOptions_BackLine:
		dc.b	10
GameOptions_PickerLines:
		dc.b	12,14
GameOptions_PickerBackLine:
		dc.b	16
GameOptions_PickerFocusRows:
		dc.b	8,12,14,16
		even

GameOptions_ChooseLabel:	levselstr "CHOOSE A LEVEL:"
GameOptions_CommonHint:		levselstr "EMPTY SHELL"
GameOptions_BackOnly:		levselstr "BACK"
GameOptions_HomeText:
		levselstr "GAMEPLAY OPTIONS"
		levselstr "MUSIC OPTIONS"
		levselstr "SFX OPTIONS"
		levselstr "SOUND DRIVER OPTIONS"
		levselstr "SOUND TEST"
		levselstr "BACK"
GameOptions_MusicText:
		levselstr "CAMPAIGN MUSIC OPTIONS"
		levselstr "2P LEVEL MUSIC OPTIONS"
		levselstr "COMMON THEME OPTIONS"
		levselstr "SOUND TEST"
		levselstr "BACK"
GameOptions_DriverText:
		levselstr "ENABLE FM6"
		levselstr "Z80 NO ATTACK"
		levselstr "DELAY FIRST FRAME"
		levselstr "SOUND TEST"
		levselstr "BACK"
GameOptions_PickerRows:
		levselstr "VERSION"
		levselstr "DRUM KIT"

Name_AIZ1:	levselstr "ANGEL ISLAND 1"
Name_AIZ2:	levselstr "ANGEL ISLAND 2"
Name_HCZ1:	levselstr "HYDROCITY 1"
Name_HCZ2:	levselstr "HYDROCITY 2"
Name_MGZ1:	levselstr "MARBLE GARDEN 1"
Name_MGZ2:	levselstr "MARBLE GARDEN 2"
Name_CNZ1:	levselstr "CARNIVAL NIGHT 1"
Name_CNZ2:	levselstr "CARNIVAL NIGHT 2"
Name_ICZ1:	levselstr "ICECAP 1"
Name_ICZ2:	levselstr "ICECAP 2"
Name_LBZ1:	levselstr "LAUNCH BASE 1"
Name_LBZ2:	levselstr "LAUNCH BASE 2"
Name_MHZ1:	levselstr "MUSHROOM HILL 1"
Name_MHZ2:	levselstr "MUSHROOM HILL 2"
Name_FBZ1:	levselstr "FLYING BATTERY 1"
Name_FBZ2:	levselstr "FLYING BATTERY 2"
Name_SOZ1:	levselstr "SANDOPOLIS 1"
Name_SOZ2:	levselstr "SANDOPOLIS 2"
Name_LRZ1:	levselstr "LAVA REEF 1"
Name_LRZ2:	levselstr "LAVA REEF 2 * HIDDEN PALACE"
Name_SSZ:	levselstr "SKY SANCTUARY"
Name_DEZ1:	levselstr "DEATH EGG 1"
Name_DEZ2:	levselstr "DEATH EGG 2"
Name_DDZ:	levselstr "THE DOOMSDAY"
Name_ALZ:	levselstr "AZURE LAKE"
Name_BPZ:	levselstr "BALLOON PARK"
Name_CGZ:	levselstr "CHROME GADGET"
Name_DPZ:	levselstr "DESERT PALACE"
Name_EMZ:	levselstr "ENDLESS MINE"

	save
	codepage LEVELSELECT
GameOptions_DefaultName:
		dc.b	"Default"
	restore
	even

GameOptions_CampaignNamePtrs:
		dc.l	Name_AIZ1, Name_AIZ2, Name_HCZ1, Name_HCZ2
		dc.l	Name_MGZ1, Name_MGZ2, Name_CNZ1, Name_CNZ2
		dc.l	Name_ICZ1, Name_ICZ2, Name_LBZ1, Name_LBZ2
		dc.l	Name_MHZ1, Name_MHZ2, Name_FBZ1, Name_FBZ2
		dc.l	Name_SOZ1, Name_SOZ2, Name_LRZ1, Name_LRZ2
		dc.l	Name_SSZ, Name_DEZ1, Name_DEZ2, Name_DDZ
GameOptions_TwopNamePtrs:
		dc.l	Name_ALZ, Name_BPZ, Name_CGZ, Name_DPZ, Name_EMZ
GameOptions_CampaignZones:
		dc.b	0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,11,11,12
GameOptions_CampaignActs:
		dc.b	1,2,1,2,1,2,1,2,1,2,1,2,1,2,1,2,1,2,1,2,0,1,2,0
GameOptions_CampaignMusic:
		dc.b	mus_AIZ1, mus_AIZ2, mus_HCZ1, mus_HCZ2
		dc.b	mus_MGZ1, mus_MGZ2, mus_CNZ1, mus_CNZ2
		dc.b	mus_ICZ1, mus_ICZ2, mus_LBZ1, mus_LBZ2
		dc.b	mus_MHZ1, mus_MHZ2, mus_FBZ1, mus_FBZ2
		dc.b	mus_SOZ1, mus_SOZ2, mus_LRZ1, mus_LRZ2
		dc.b	mus_SSZ, mus_DEZ1, mus_DEZ2, mus_DDZ
GameOptions_TwopMusic:
		dc.b	mus_ALZ, mus_BPZ, mus_CGZ, mus_DPZ, mus_EMZ
		even
