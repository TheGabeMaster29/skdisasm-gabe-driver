; ---------------------------------------------------------------------------
; Game Options — one page on the stock Sound Options open/draw path.
; S3&K / Complete only.
;
; Open path matches tip 1cf4448 through Pal_FadeFromBlack: BuildPlane draws
; this single list before fade. No StartRedesign / post-fade plane rebuild.
;
; Rows: Choose A Level:<name>, Version, Drum Kit (campaign song),
;       2P Level:<name>, Version, Drum Kit (2P song),
;       Enable FM6, Z80 No Attack, Delay First Frame, Sound Test, Back.
; No titles. No FM1–5 / DAC / PSG / UVB. Kits are soft-RAM per song.
; ---------------------------------------------------------------------------

SoundOpt_CampaignLevel = 0
SoundOpt_CampaignVer = 1
SoundOpt_CampaignKit = 2
SoundOpt_TwopLevel = 3
SoundOpt_TwopVer = 4
SoundOpt_TwopKit = 5
SoundOpt_FM6 = 6
SoundOpt_NoAttack = 7
SoundOpt_Delay = 8
SoundOpt_SoundTest = 9
SoundOpt_Back = 10
SoundOpt_Rows = 11
SoundOpt_LabelCol = 8
SoundOpt_ValueCol = 30
SoundOpt_DefaultNameLen = 7
; Label through Default / kit / *XX* value.
SoundOpt_RowWidth = SoundOpt_ValueCol+SoundOpt_DefaultNameLen-SoundOpt_LabelCol

GOCampaign_Count = 24
GOTwop_Count = 5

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
		bsr.w	SoundOptions_InitState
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
		bra.w	SoundOptions_Main
; ---------------------------------------------------------------------------
; Level select already has this font and background. Only the name table
; changes, so the song is not stopped for another art decompress.

SoundOptions_FromLevel:
		jsr	(Pal_FadeToBlack).l
		bsr.w	SoundOptions_InitState
		bsr.w	SoundOptions_BuildPlane
		move	#$2700,sr
		moveq	#palette_line_0,d3
		bsr.w	SoundOptions_DrawAll
		move.w	#palette_line_3,d3
		bsr.w	SoundOptions_DrawSelected
		move	#$2300,sr
		jsr	(Pal_FadeFromBlack).l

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

; Soft-RAM init only — no VDP. Safe during the stock open path.
SoundOptions_InitState:
		clr.b	(Sound_options_cursor).w
		clr.b	(Game_options_campaign_index).w
		clr.b	(Game_options_twop_index).w
		move.b	#1,(Game_options_remembered_act).w
		bra.w	SoundOptions_InitSongKits

; =============== S U B R O U T I N E =======================================

SoundOptions_InitSongKits:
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
		cmpi.b	#SoundOpt_CampaignLevel,d0
		beq.w	SoundOptions_CampaignNav
		cmpi.b	#SoundOpt_TwopLevel,d0
		beq.w	SoundOptions_TwopNav
		cmpi.b	#SoundOpt_CampaignVer,d0
		beq.w	SoundOptions_CampaignVerAdj
		cmpi.b	#SoundOpt_TwopVer,d0
		beq.w	SoundOptions_TwopVerAdj
		cmpi.b	#SoundOpt_CampaignKit,d0
		beq.w	SoundOptions_CampaignKitAdj
		cmpi.b	#SoundOpt_TwopKit,d0
		beq.w	SoundOptions_TwopKitAdj
		lea	(Clone_Driver_RAM+SMPS_RAM.v_smps_ch_enable+6).w,a1
		cmpi.b	#SoundOpt_FM6,d0
		beq.s	SoundOptions_Flip
		lea	(Clone_Driver_RAM+SMPS_RAM.v_smps_no_attack).w,a1
		cmpi.b	#SoundOpt_NoAttack,d0
		beq.s	SoundOptions_Flip
		lea	(Clone_Driver_RAM+SMPS_RAM.v_smps_delay_frame).w,a1
		bra.s	SoundOptions_Flip

SoundOptions_AdjustDone:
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

SoundOptions_CampaignNav:
		moveq	#0,d2			; 0 = campaign
		bra.w	SoundOptions_LevelNav

SoundOptions_TwopNav:
		moveq	#1,d2			; 1 = 2P
		bra.w	SoundOptions_LevelNav

; d2 = 0 campaign / 1 2P. Left/Right step (no wrap). A/B zone step (campaign).
; C plays that entry's music. Kit for the current entry is synced on play.
SoundOptions_LevelNav:
		move.b	(Ctrl_1_pressed).w,d1
		btst	#button_left,d1
		beq.s	.right
		tst.b	d2
		bne.s	.twopleft
		tst.b	(Game_options_campaign_index).w
		beq.s	.right
		subq.b	#1,(Game_options_campaign_index).w
		bra.s	.right
.twopleft:
		tst.b	(Game_options_twop_index).w
		beq.s	.right
		subq.b	#1,(Game_options_twop_index).w
.right:
		btst	#button_right,d1
		beq.s	.ab
		tst.b	d2
		bne.s	.twopright
		move.b	(Game_options_campaign_index).w,d0
		cmpi.b	#GOCampaign_Count-1,d0
		bhs.s	.ab
		addq.b	#1,(Game_options_campaign_index).w
		bra.s	.ab
.twopright:
		move.b	(Game_options_twop_index).w,d0
		cmpi.b	#GOTwop_Count-1,d0
		bhs.s	.ab
		addq.b	#1,(Game_options_twop_index).w
.ab:
		tst.b	d2
		bne.s	.c			; no A zone step on 2P list
		btst	#button_A,d1
		beq.s	.c
		moveq	#1,d3
		bsr.w	SoundOptions_StepZone
		; B leave is handled in Main for non-SoundTest rows.
.c:
		btst	#button_C,d1
		beq.s	.done
		move.w	d2,-(sp)
		bsr.w	SoundOptions_PlayLevelMusic
		move.w	(sp)+,d2
.done:
		rts

; A steps campaign zone forward (shared remembered act). B leave is handled
; in Main, so only A uses this on the single page.
SoundOptions_StepZone:
		moveq	#0,d0
		move.b	(Game_options_campaign_index).w,d0
		lea	(SoundOptions_CampaignZones).l,a0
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
		lea	(SoundOptions_CampaignActs).l,a1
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
		move.b	d0,(Game_options_campaign_index).w
		lea	(SoundOptions_CampaignActs).l,a1
		move.b	(a1,d0.w),d5
		beq.s	.done
		move.b	d5,(Game_options_remembered_act).w
.done:
		rts

; Version is stuck at Default — Left/Right no-op. C still plays that entry.
SoundOptions_CampaignVerAdj:
		moveq	#0,d2
		bra.s	SoundOptions_PlayIfC

SoundOptions_TwopVerAdj:
		moveq	#1,d2
		bra.s	SoundOptions_PlayIfC

SoundOptions_CampaignKitAdj:
		moveq	#0,d2
		bra.s	SoundOptions_CycleKit

SoundOptions_TwopKitAdj:
		moveq	#1,d2
; fall through

; d2 = 0 campaign / 1 2P. Cycles that entry's soft-RAM kit and live DAC_DrumKit.
; C plays/replays that entry's music (same as on the level row).
SoundOptions_CycleKit:
		bsr.w	SoundOptions_KitPtr
		moveq	#0,d0
		move.b	(a1),d0
		cmpi.b	#DACKit__Last,d0
		bls.s	.known
		moveq	#DACKit_S3K,d0
.known:
		move.b	(Ctrl_1_pressed).w,d1
		andi.b	#button_left_mask|button_right_mask,d1
		beq.s	SoundOptions_PlayIfC
		btst	#button_left,d1
		beq.s	.right
		move.b	SoundOptions_KitPrev(pc,d0.w),d0
.right:
		btst	#button_right,d1
		beq.s	.store
		move.b	SoundOptions_KitNext(pc,d0.w),d0
.store:
		move.b	d0,(a1)
		move.b	d0,(DAC_DrumKit).w
SoundOptions_PlayIfC:
		move.b	(Ctrl_1_pressed).w,d1
		btst	#button_C,d1
		beq.s	.done
		bra.w	SoundOptions_PlayLevelMusic
.done:
		rts
; ---------------------------------------------------------------------------
; S3K → S2 → S1P → S3K
SoundOptions_KitNext:
		dc.b	DACKit_S12
		dc.b	DACKit_S1P
		dc.b	DACKit_S3K
		even
SoundOptions_KitPrev:
		dc.b	DACKit_S1P
		dc.b	DACKit_S3K
		dc.b	DACKit_S12
		even
; ---------------------------------------------------------------------------

; d2 = 0 campaign / 1 2P. Returns a1 → Song_Kit_Table entry.
SoundOptions_KitPtr:
		moveq	#0,d0
		tst.b	d2
		bne.s	.twop
		move.b	(Game_options_campaign_index).w,d0
		bra.s	.ptr
.twop:
		move.b	(Game_options_twop_index).w,d0
		addi.w	#GOCampaign_Count,d0
.ptr:
		lea	(Song_Kit_Table).w,a1
		lea	(a1,d0.w),a1
		rts

; d2 = 0 campaign / 1 2P.
SoundOptions_PlayLevelMusic:
		bsr.w	SoundOptions_KitPtr
		move.b	(a1),(DAC_DrumKit).w
		moveq	#0,d0
		tst.b	d2
		bne.s	.twop
		move.b	(Game_options_campaign_index).w,d0
		lea	(SoundOptions_CampaignMusic).l,a0
		move.b	(a0,d0.w),d0
		bra.s	.play
.twop:
		move.b	(Game_options_twop_index).w,d0
		lea	(SoundOptions_TwopMusic).l,a0
		move.b	(a0,d0.w),d0
.play:
		andi.w	#$FF,d0
		jmp	(Play_Music).l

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
		; Campaign level label: "CHOOSE A LEVEL: <name>"
		moveq	#0,d2
		moveq	#SoundOpt_CampaignLevel,d4
		lea	(SoundOptions_ChoosePrefix).l,a0
		bsr.w	SoundOptions_StampLevelLabel
		; Campaign Version = Default
		lea	(SoundOptions_DefaultName).l,a0
		moveq	#SoundOpt_CampaignVer,d0
		bsr.w	SoundOptions_ValueAt
		bsr.w	SoundOptions_Copy7
		; Campaign kit
		moveq	#0,d2
		bsr.w	SoundOptions_KitPtr
		moveq	#0,d0
		move.b	(a1),d0
		cmpi.b	#DACKit__Last,d0
		bls.s	.ckitok
		moveq	#0,d0
.ckitok:
		bsr.w	SoundOptions_NameOff
		lea	(DrumKit_Names).l,a0
		lea	(a0,d0.w),a0
		moveq	#SoundOpt_CampaignKit,d0
		bsr.w	SoundOptions_ValueAt
		bsr.w	SoundOptions_Copy3
		; 2P level label: "2P LEVEL: <name>"
		moveq	#1,d2
		moveq	#SoundOpt_TwopLevel,d4
		lea	(SoundOptions_TwopPrefix).l,a0
		bsr.w	SoundOptions_StampLevelLabel
		; 2P Version = Default
		lea	(SoundOptions_DefaultName).l,a0
		moveq	#SoundOpt_TwopVer,d0
		bsr.w	SoundOptions_ValueAt
		bsr.w	SoundOptions_Copy7
		; 2P kit
		moveq	#1,d2
		bsr.w	SoundOptions_KitPtr
		moveq	#0,d0
		move.b	(a1),d0
		cmpi.b	#DACKit__Last,d0
		bls.s	.tkitok
		moveq	#0,d0
.tkitok:
		bsr.w	SoundOptions_NameOff
		lea	(DrumKit_Names).l,a0
		lea	(a0,d0.w),a0
		moveq	#SoundOpt_TwopKit,d0
		bsr.w	SoundOptions_ValueAt
		bsr.w	SoundOptions_Copy3
		; Enable FM6
		moveq	#0,d0
		move.b	(Clone_Driver_RAM+SMPS_RAM.v_smps_ch_enable+6).w,d0
		andi.b	#1,d0
		bsr.w	SoundOptions_NameOff
		lea	(OnOff_Names).l,a0
		lea	(a0,d0.w),a0
		moveq	#SoundOpt_FM6,d0
		bsr.w	SoundOptions_ValueAt
		bsr.w	SoundOptions_Copy3
		; Z80 No Attack
		moveq	#0,d0
		move.b	(Clone_Driver_RAM+SMPS_RAM.v_smps_no_attack).w,d0
		andi.b	#1,d0
		bsr.w	SoundOptions_NameOff
		lea	(OnOff_Names).l,a0
		lea	(a0,d0.w),a0
		moveq	#SoundOpt_NoAttack,d0
		bsr.w	SoundOptions_ValueAt
		bsr.w	SoundOptions_Copy3
		; Delay First Frame
		moveq	#0,d0
		move.b	(Clone_Driver_RAM+SMPS_RAM.v_smps_delay_frame).w,d0
		andi.b	#1,d0
		bsr.w	SoundOptions_NameOff
		lea	(OnOff_Names).l,a0
		lea	(a0,d0.w),a0
		moveq	#SoundOpt_Delay,d0
		bsr.w	SoundOptions_ValueAt
		bsr.w	SoundOptions_Copy3
		; Sound Test *XX*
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
; a0 = length-prefixed prefix string (levselstr).
; d2 = 0 campaign / 1 2P. d4 = row index.
; Writes prefix + current level name into the label columns, clearing the rest
; of the highlight width so leftover letters do not stick.
SoundOptions_StampLevelLabel:
		move.w	d2,-(sp)
		move.w	d4,d0
		lea	(SoundOptions_Lines).l,a2
		move.b	(a2,d0.w),d0
		andi.w	#$FF,d0
		mulu.w	#40*2,d0
		addi.w	#SoundOpt_LabelCol*2,d0
		lea	(RAM_start).l,a1
		lea	(a1,d0.w),a1
		move.l	a1,-(sp)
		; Clear through the end of the 40-cell row (not only RowWidth),
		; so a shorter name never leaves leftover letters.
		moveq	#(40-SoundOpt_LabelCol)-1,d1
.clr:
		clr.w	(a1)+
		dbf	d1,.clr
		movea.l	(sp)+,a1
		move.w	#(40-SoundOpt_LabelCol),d5	; cells left on this line
		moveq	#0,d1
		move.b	(a0)+,d1			; prefix length-1
.pchar:
		tst.w	d5
		beq.s	.pdone
		moveq	#0,d0
		move.b	(a0)+,d0
		move.w	d0,(a1)+
		subq.w	#1,d5
		dbf	d1,.pchar
		bra.s	.prefixdone
.pdone:
		; Prefix exhausted the row; skip remaining prefix bytes.
		tst.w	d1
		bmi.s	.prefixdone
.pskip:
		addq.l	#1,a0
		dbf	d1,.pskip
.prefixdone:
		move.w	(sp)+,d2
		bsr.w	SoundOptions_CurrentName
		moveq	#0,d1
		move.b	(a0)+,d1			; name length-1
.nchar:
		tst.w	d5
		beq.s	.ndone
		moveq	#0,d0
		move.b	(a0)+,d0
		move.w	d0,(a1)+
		subq.w	#1,d5
		dbf	d1,.nchar
		rts
.ndone:
		rts

; d2 = 0 campaign / 1 2P. Returns a0 → levselstr of current name.
SoundOptions_CurrentName:
		moveq	#0,d0
		tst.b	d2
		bne.s	.twop
		move.b	(Game_options_campaign_index).w,d0
		add.w	d0,d0
		lea	(SoundOptions_CampaignNamePtrs).l,a1
		movea.l	(a1,d0.w),a0
		rts
.twop:
		move.b	(Game_options_twop_index).w,d0
		add.w	d0,d0
		lea	(SoundOptions_TwopNamePtrs).l,a1
		movea.l	(a1,d0.w),a0
		rts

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

SoundOptions_Copy7:
		moveq	#SoundOpt_DefaultNameLen-1,d1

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
		cmpi.b	#SoundOpt_Rows,d0
		blo.s	.ok
		moveq	#0,d0
		move.b	d0,(Sound_options_cursor).w
.ok:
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
; 11 rows, every-other line starting at 6 (fits 28-line plane).
SoundOptions_Lines:
		dc.b	6,8,10,12,14,16,18,20,22,24,26
		even
; Static skeleton labels. Level rows are rewritten by StampValues with the
; baked "…: <name>" string; placeholders keep BuildPlane length-safe.
SoundOptions_Text:
		levselstr "CHOOSE A LEVEL:"
		levselstr "VERSION"
		levselstr "DRUM KIT"
		levselstr "2P LEVEL:"
		levselstr "VERSION"
		levselstr "DRUM KIT"
		levselstr "ENABLE FM6"
		levselstr "Z80 NO ATTACK"
		levselstr "DELAY FIRST FRAME"
		levselstr "SOUND TEST"
		levselstr "BACK"

SoundOptions_ChoosePrefix:	levselstr "CHOOSE A LEVEL: "
SoundOptions_TwopPrefix:	levselstr "2P LEVEL: "

; Full retail Complete campaign display names (design note order).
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
SoundOptions_DefaultName:
		dc.b	"Default"
; The level select font has no slash and no plus.
DrumKit_Names:
		dc.b "S3K"
		dc.b "S2 "
		dc.b "S1P"
OnOff_Names:
		dc.b "OFF"
		dc.b "ON "
SoundOpt_Star:
		dc.b "*"
	restore
	even

SoundOptions_CampaignNamePtrs:
		dc.l	Name_AIZ1, Name_AIZ2, Name_HCZ1, Name_HCZ2
		dc.l	Name_MGZ1, Name_MGZ2, Name_CNZ1, Name_CNZ2
		dc.l	Name_ICZ1, Name_ICZ2, Name_LBZ1, Name_LBZ2
		dc.l	Name_MHZ1, Name_MHZ2, Name_FBZ1, Name_FBZ2
		dc.l	Name_SOZ1, Name_SOZ2, Name_LRZ1, Name_LRZ2
		dc.l	Name_SSZ, Name_DEZ1, Name_DEZ2, Name_DDZ
SoundOptions_TwopNamePtrs:
		dc.l	Name_ALZ, Name_BPZ, Name_CGZ, Name_DPZ, Name_EMZ
; Zone ids for A-step (0=AIZ … 12=DDZ). SSZ/DDZ are one-act (act 0).
SoundOptions_CampaignZones:
		dc.b	0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,11,11,12
SoundOptions_CampaignActs:
		dc.b	1,2,1,2,1,2,1,2,1,2,1,2,1,2,1,2,1,2,1,2,0,1,2,0
SoundOptions_CampaignMusic:
		dc.b	mus_AIZ1, mus_AIZ2, mus_HCZ1, mus_HCZ2
		dc.b	mus_MGZ1, mus_MGZ2, mus_CNZ1, mus_CNZ2
		dc.b	mus_ICZ1, mus_ICZ2, mus_LBZ1, mus_LBZ2
		dc.b	mus_MHZ1, mus_MHZ2, mus_FBZ1, mus_FBZ2
		dc.b	mus_SOZ1, mus_SOZ2, mus_LRZ1, mus_LRZ2
		dc.b	mus_SSZ, mus_DEZ1, mus_DEZ2, mus_DDZ
SoundOptions_TwopMusic:
		dc.b	mus_ALZ, mus_BPZ, mus_CGZ, mus_DPZ, mus_EMZ
		even
