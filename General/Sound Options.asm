; ---------------------------------------------------------------------------
; Game Options (formerly Sound Options). S3&K / Complete only.
;
; Rebuilt from current master Sound Options open/draw/main path. Sub-pages
; swap in place (rebuild Plane A only — no palette fade between pages).
; Pages: Home, Music, Sound Driver, Campaign / 2P pickers, Common Theme shell.
; Channel enables persist to SRAM. No Global drum kit row.
; ---------------------------------------------------------------------------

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

GODriver_FM1 = 0
GODriver_FM6 = 5
GODriver_DAC = 6
GODriver_PSG1 = 7
GODriver_NoAttack = 10
GODriver_Delay = 11
GODriver_Test = 12
GODriver_Back = 13
GODriver_Rows = 14

GOFocus_Picker = 0
GOFocus_Version = 1
GOFocus_Kit = 2
GOFocus_Back = 3
GOFocus_Count = 4

GOCampaign_Count = 24
GOTwop_Count = 5

; Same columns as master Sound Options.
SoundOpt_LabelCol = 10
SoundOpt_ValueCol = 28
SoundOpt_ValueWidth = 7
SoundOpt_RowWidth = SoundOpt_ValueCol+SoundOpt_ValueWidth-SoundOpt_LabelCol
SoundOpt_TitleRow = 2

; ---------------------------------------------------------------------------
SoundOptions:
		; Title_screen_option survives a soft reset. Keep 1 PLAYER /
		; Competition; SOUND / Sound Test come back on 1 PLAYER.
		move.b	(Title_screen_option).w,d0
		cmpi.b	#2,d0
		blo.s	.keeptitle
		clr.b	(Title_screen_option).w
.keeptitle:
		clr.b	(Game_options_page).w
		clr.b	(Sound_options_cursor).w
		clr.b	(Game_options_index).w
		move.b	#1,(Game_options_remembered_act).w
		bsr.w	GameOptions_InitSongKits
		cmpi.b	#1,(Sound_options_source).w
		beq.w	SoundOptions_FromLevel
		; Title uses $8B03 line H-scroll. Kill that and any Nem PLC
		; *before* the enter fade so Pal_Fade/VInt cannot DMA line-scroll
		; soup or hang in Process_Nem_Queue (GPGX: pads die after fade-in).
		bsr.w	GameOptions_ResetDisplay
		jsr	(Clear_Nem_Queue).l
		jsr	(Pal_FadeToBlack).l
		; Title theme is still fading. Leave ints on through the art
		; load so a blank VInt can run the sound driver (master path).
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
		move.w	#$9200,(a6)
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
		move.w	#$8F02,(VDP_control_port).l
		move.l	#vdpComm(VRAM_Plane_B_Name_Table,VRAM,WRITE),d0
		moveq	#40-1,d1
		moveq	#28-1,d2
		jsr	(Plane_Map_To_VRAM).l
		bsr.w	GameOptions_BuildPlane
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
		move.w	#$8F02,(VDP_control_port).l
		moveq	#palette_line_0,d3
		bsr.w	GameOptions_DrawAll
		move.w	#palette_line_3,d3
		bsr.w	GameOptions_DrawSelected
		move	#$2300,sr
		; Drop any Nem state left from fade PLC work before VInt_16.
		jsr	(Clear_Nem_Queue).l
		move.b	#VInt_ID_16,(V_int_routine).w
		jsr	(Wait_VSync).l
		move.w	(VDP_reg_1_command).w,d0
		ori.b	#$40,d0
		move.w	d0,(VDP_control_port).l
		jsr	(Pal_FadeFromBlack).l
		bra.w	SoundOptions_Main

; Level select already has this font and background. Only the name table
; changes. Still force scroll/window/auto-inc so a title→select→options
; path cannot keep $8B03 line scroll.
SoundOptions_FromLevel:
		bsr.w	GameOptions_ResetDisplay
		jsr	(Clear_Nem_Queue).l
		jsr	(Pal_FadeToBlack).l
		bsr.w	GameOptions_BuildPlane
		move	#$2700,sr
		move.w	#$8F02,(VDP_control_port).l
		moveq	#palette_line_0,d3
		bsr.w	GameOptions_DrawAll
		move.w	#palette_line_3,d3
		bsr.w	GameOptions_DrawSelected
		move	#$2300,sr
		jsr	(Clear_Nem_Queue).l
		jsr	(Pal_FadeFromBlack).l

SoundOptions_Main:
		move.b	#VInt_ID_16,(V_int_routine).w
		jsr	(Wait_VSync).l
		bsr.w	GameOptions_Controls
		; d0: 0 stay, 1 in-place page swap, 2 exit
		tst.b	d0
		beq.s	SoundOptions_Draw
		cmpi.b	#2,d0
		beq.w	SoundOptions_Exit
		clr.b	(Sound_options_cursor).w
		bsr.w	GameOptions_BuildPlane
		; fall through — no mid-menu fade

SoundOptions_Draw:
		move	#$2700,sr
		move.w	#$8F02,(VDP_control_port).l
		bsr.w	GameOptions_StampDynamic
		moveq	#palette_line_0,d3
		bsr.w	GameOptions_DrawAll
		move.w	#palette_line_3,d3
		bsr.w	GameOptions_DrawSelected
		move	#$2300,sr
		lea	(AniPLC_SONICMILES).l,a2
		jsr	(AnimateTiles_DoAniPLC).l
		bra.w	SoundOptions_Main

SoundOptions_Exit:
		jsr	(DriverOptions_Save).l
		cmpi.b	#1,(Sound_options_source).w
		bne.s	.sega
		move.b	#2,(Sound_options_source).w
		move.b	#GameMode_LevelSelect,(Game_mode).w
		rts
.sega:
		clr.b	(Title_screen_option).w
		move.b	#GameMode_SegaScreen,(Game_mode).w
		rts

; ---------------------------------------------------------------------------
; Full-screen H-scroll, window off, auto-inc 2, clear scroll/sprite DMA sources.
GameOptions_ResetDisplay:
		lea	(VDP_control_port).l,a6
		move.w	#$8B00,(a6)
		move.w	#$9200,(a6)
		move.w	#$8F02,(a6)
		clearRAM	H_scroll_buffer,(H_scroll_buffer_end-H_scroll_buffer)
		clearRAM	Sprite_table,(Sprite_table_end-Sprite_table)
		clr.l	(V_scroll_value).w
		rts

; ---------------------------------------------------------------------------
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

; ---------------------------------------------------------------------------
; Build plane buffer then upload Plane A — same shape as master Sound Options.
GameOptions_BuildPlane:
		lea	(RAM_start).l,a3
		move.w	#bytesToWcnt($28*$1C*2),d1
.clear:
		clr.w	(a3)+
		dbf	d1,.clear

		bsr.w	GameOptions_ClampPage
		move.w	d0,d7
		add.w	d0,d0
		lea	(GameOptions_TitlePtrs).l,a0
		movea.l	(a0,d0.w),a1
		moveq	#SoundOpt_TitleRow,d4
		bsr.w	GameOptions_WriteCentered

		move.w	d7,d0
		add.w	d0,d0
		move.w	GameOptions_BuildJump(pc,d0.w),d0
		jsr	GameOptions_BuildJump(pc,d0.w)

		bsr.w	GameOptions_StampDynamic
		move	#$2700,sr
		move.w	#$8F02,(VDP_control_port).l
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
		moveq	#10,d4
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

; ---------------------------------------------------------------------------
; Controls. d0 = 0 stay, 1 change page, 2 exit.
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
		bsr.w	GameOptions_SoundTest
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
		bsr.w	GameOptions_SoundTest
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
		bsr.w	GameOptions_SoundTest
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
		jmp	(DriverOptions_Save).l

GameOptions_DriverAdjust:
		move.b	(Ctrl_1_pressed).w,d1
		andi.b	#button_left_mask|button_right_mask,d1
		beq.s	.done
		moveq	#0,d0
		move.b	(Sound_options_cursor).w,d0
		cmpi.b	#GODriver_NoAttack,d0
		beq.s	.noatk
		cmpi.b	#GODriver_Delay,d0
		beq.s	.delay
		lea	(Clone_Driver_RAM+SMPS_RAM.v_smps_ch_enable).w,a1
		cmpi.b	#GODriver_DAC,d0
		beq.s	.dac
		cmpi.b	#GODriver_PSG1,d0
		bhs.s	.toggle
		addq.b	#1,d0
		bra.s	.toggle
.dac:
		moveq	#0,d0
.toggle:
		andi.w	#$FF,d0
		eori.b	#1,(a1,d0.w)
.done:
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
		jmp	(DriverOptions_Save).l

; ---------------------------------------------------------------------------
GameOptions_SoundTest:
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
		move.b	DrumKit_Prev(pc,d0.w),d0
.right:
		btst	#button_right,d1
		beq.s	.store
		move.b	DrumKit_Next(pc,d0.w),d0
.store:
		move.b	d0,(a1)
		move.b	d0,(DAC_DrumKit).w
		rts

DrumKit_Next:
		dc.b	DACKit_S1P
		dc.b	DACKit_S3K
		dc.b	DACKit_S12
		even
DrumKit_Prev:
		dc.b	DACKit_S12
		dc.b	DACKit_S1P
		dc.b	DACKit_S3K
		even

GameOptions_PlayLevelMusic:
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

; ---------------------------------------------------------------------------
GameOptions_StampDynamic:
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
		bra.w	GameOptions_Copy3

.driver:
		lea	(Clone_Driver_RAM+SMPS_RAM.v_smps_ch_enable).w,a3
		moveq	#0,d4
.fm:
		move.b	1(a3,d4.w),d0
		andi.b	#1,d0
		move.w	d4,d5
		bsr.w	GameOptions_StampOnOffDriver
		addq.w	#1,d4
		cmpi.w	#5,d4
		blo.s	.fm
		move.b	6(a3),d0
		andi.b	#1,d0
		moveq	#5,d5
		bsr.w	GameOptions_StampOnOffDriver
		move.b	(a3),d0
		andi.b	#1,d0
		moveq	#6,d5
		bsr.w	GameOptions_StampOnOffDriver
		moveq	#0,d4
.psg:
		move.b	7(a3,d4.w),d0
		andi.b	#1,d0
		move.w	d4,d5
		addq.w	#7,d5
		bsr.w	GameOptions_StampOnOffDriver
		addq.w	#1,d4
		cmpi.w	#3,d4
		blo.s	.psg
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
		bra.w	GameOptions_Copy3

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
		bsr.w	GameOptions_HexDigit
		move.b	d2,d0
		bsr.w	GameOptions_HexDigit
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

GameOptions_Copy3:
		moveq	#3-1,d1
.c:
		moveq	#0,d0
		move.b	(a0)+,d0
		move.w	d0,(a1)+
		dbf	d1,.c
		rts

GameOptions_Copy7:
		moveq	#7-1,d1
.c:
		moveq	#0,d0
		move.b	(a0)+,d0
		move.w	d0,(a1)+
		dbf	d1,.c
		rts

GameOptions_HexDigit:
		andi.w	#$F,d0
		cmpi.b	#$A,d0
		blo.s	.digit
		addi.b	#4,d0
.digit:
		addi.b	#$10,d0
		move.w	d0,(a1)+
		rts

; ---------------------------------------------------------------------------
; Draw — identical algorithm to master Sound Options.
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
		bsr.w	GameOptions_DrawRow
		dbf	d5,.row
		rts
.common:
		moveq	#20,d4
		bra.w	GameOptions_DrawRow
.picker:
		lea	(GameOptions_PickerFocusRows).l,a2
		moveq	#GOFocus_Count-1,d5
.prow:
		moveq	#0,d4
		move.b	(a2)+,d4
		bsr.w	GameOptions_DrawRow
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
		bra.w	GameOptions_DrawRow
.common:
		moveq	#20,d4
		bra.w	GameOptions_DrawRow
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

; d3 = palette to add. d4 = nametable line.
GameOptions_DrawRow:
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

; ---------------------------------------------------------------------------
GameOptions_RowCounts:
		dc.b	GOHome_Rows, GOMusic_Rows, GODriver_Rows, 0, 0, 1
		even
GameOptions_LineTablePtrs:
		dc.l	GameOptions_HomeLines
		dc.l	GameOptions_MusicLines
		dc.l	GameOptions_DriverLines
GameOptions_TitlePtrs:
		dc.l	GameOptions_TitleHome
		dc.l	GameOptions_TitleMusic
		dc.l	GameOptions_TitleDriver
		dc.l	GameOptions_TitleCampaign
		dc.l	GameOptions_TitleTwop
		dc.l	GameOptions_TitleCommon

GameOptions_HomeLines:
		dc.b	5,7,9,11,13,20
GameOptions_MusicLines:
		dc.b	5,7,9,11,20
GameOptions_DriverLines:
		dc.b	4,5,6,7,8,9,10,11,12,13,14,15,17,20
GameOptions_BackLine:
		dc.b	20
GameOptions_PickerLines:
		dc.b	12,14
GameOptions_PickerBackLine:
		dc.b	20
GameOptions_PickerFocusRows:
		dc.b	8,12,14,20
		even

; levselstr switches codepage itself. Keep ASCII name tables in one block
; like master Sound Options (no outer codepage wrapping levselstr).
GameOptions_TitleHome:		levselstr "GAME OPTIONS"
GameOptions_TitleMusic:		levselstr "MUSIC OPTIONS"
GameOptions_TitleDriver:	levselstr "SOUND DRIVER OPTIONS"
GameOptions_TitleCampaign:	levselstr "CAMPAIGN MUSIC OPTIONS"
GameOptions_TitleTwop:		levselstr "2P LEVEL MUSIC OPTIONS"
GameOptions_TitleCommon:	levselstr "COMMON THEME OPTIONS"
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
		levselstr "ENABLE FM1"
		levselstr "ENABLE FM2"
		levselstr "ENABLE FM3"
		levselstr "ENABLE FM4"
		levselstr "ENABLE FM5"
		levselstr "ENABLE FM6"
		levselstr "ENABLE DAC"
		levselstr "ENABLE PSG1"
		levselstr "ENABLE PSG2"
		levselstr "ENABLE PSG3"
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
DrumKit_Names:
		dc.b	"S3K"
		dc.b	"S2 "
		dc.b	"S1P"
OnOff_Names:
		dc.b	"OFF"
		dc.b	"ON "
SoundOpt_Star:
		dc.b	"*"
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
