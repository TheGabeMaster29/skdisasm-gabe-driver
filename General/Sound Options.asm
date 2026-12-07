;; ---------------------------------------------------------------------------
; Game Options (formerly Sound Options). Multi-page menu for S3&K / Complete.
; Pages: Home, Music Options, Sound Driver Options, Campaign / 2P pickers,
; Common Theme shell. Per-song drum kits (no Global). Channel enables persist.
; SRAM is written when leaving a page that owns lasting fields.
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

; Driver rows: FM1-5, FM6, DAC, PSG1-3, Z80 No Attack, Delay First Frame, Sound Test, Back
GODriver_FM1 = 0
GODriver_FM6 = 5
GODriver_DAC = 6
GODriver_PSG1 = 7
GODriver_NoAttack = 10
GODriver_Delay = 11
GODriver_Test = 12
GODriver_Back = 13
GODriver_Rows = 14

; Campaign/2P focus: level name, Version, Drum Kit, Back
GOFocus_Picker = 0
GOFocus_Version = 1
GOFocus_Kit = 2
GOFocus_Back = 3
GOFocus_Count = 4

GOCampaign_Count = 24
GOTwop_Count = 5

SoundOpt_LabelCol = 8
SoundOpt_ValueCol = 26
SoundOpt_RowWidth = 24
SoundOpt_TitleRow = 2
SoundOpt_FirstRow = 5

SoundOptions:
		move.b	(Title_screen_option).w,d0
		cmpi.b	#2,d0
		blo.s	.keeptitle
		clr.b	(Title_screen_option).w
.keeptitle:
		clr.b	(Game_options_page).w
		clr.b	(Sound_options_cursor).w
		move.b	#1,(Game_options_remembered_act).w
		bsr.w	GameOptions_InitSongKits
		cmpi.b	#1,(Sound_options_source).w
		beq.w	SoundOptions_FromLevel
		; Title theme is still fading. Keep interrupts on through the art
		; load so a blank VInt can run the sound driver (same as before).
		jsr	(Pal_FadeToBlack).l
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
		clr.l	(Nem_decomp_queue).w
		clr.w	(Nem_patterns_left).w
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
		bsr.w	GameOptions_Paint
		move.b	#VInt_ID_16,(V_int_routine).w
		jsr	(Wait_VSync).l
		move.w	(VDP_reg_1_command).w,d0
		ori.b	#$40,d0
		move.w	d0,(VDP_control_port).l
		jsr	(Pal_FadeFromBlack).l
		bra.w	SoundOptions_Main

SoundOptions_FromLevel:
		; Level select already has the font/background. Reset scroll and
		; any leftover Nem queue so fade/draw cannot fight mid-transfer.
		jsr	(Pal_FadeToBlack).l
		clearRAM	H_scroll_buffer,(H_scroll_buffer_end-H_scroll_buffer)
		clearRAM	Sprite_table,(Sprite_table_end-Sprite_table)
		clr.l	(V_scroll_value).w
		clr.l	(Nem_decomp_queue).w
		clr.w	(Nem_patterns_left).w
		move.w	#$8F02,(VDP_control_port).l
		bsr.w	GameOptions_BuildPlane
		bsr.w	GameOptions_Paint
		jsr	(Pal_FadeFromBlack).l

SoundOptions_Main:
		move.b	#VInt_ID_16,(V_int_routine).w
		jsr	(Wait_VSync).l
		moveq	#0,d0
		bsr.w	GameOptions_Controls
		andi.w	#$FF,d0			; only the low byte is the leave code
		bne.s	.leave
.draw:
		bsr.w	GameOptions_StampDynamic
		bsr.w	GameOptions_Paint
		lea	(AniPLC_SONICMILES).l,a2
		jsr	(AnimateTiles_DoAniPLC).l
		bra.w	SoundOptions_Main

.leave:
		; d0 = 1 rebuild same screen after page change, 2 exit Game Options
		cmpi.b	#2,d0
		beq.w	SoundOptions_Exit
		jsr	(Pal_FadeToBlack).l
		clr.b	(Sound_options_cursor).w
		move.w	#$8F02,(VDP_control_port).l
		bsr.w	GameOptions_BuildPlane
		bsr.w	GameOptions_Paint
		jsr	(Pal_FadeFromBlack).l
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
GameOptions_InitSongKits:
		; If any kit is out of range, fill the table from DAC_DrumKit (or S3K).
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

; ---------------------------------------------------------------------------
GameOptions_Paint:
		; Highlight pass. Keep $8F02 so row writes stay horizontal.
		move.w	#$8F02,(VDP_control_port).l
		move	#$2700,sr
		moveq	#palette_line_0,d3
		bsr.w	GameOptions_DrawAll
		move.w	#palette_line_3,d3
		bsr.w	GameOptions_DrawSelected
		move	#$2300,sr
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
		; Title
		add.w	d0,d0
		lea	(GameOptions_TitlePtrs).l,a0
		movea.l	(a0,d0.w),a1
		moveq	#SoundOpt_TitleRow,d4
		bsr.w	GameOptions_WriteCentered
		; Body by page
		bsr.w	GameOptions_ClampPage
		add.w	d0,d0
		move.w	GameOptions_BuildJump(pc,d0.w),d0
		jmp	GameOptions_BuildJump(pc,d0.w)
GameOptions_BuildJump:
		dc.w	.home-GameOptions_BuildJump
		dc.w	.music-GameOptions_BuildJump
		dc.w	.driver-GameOptions_BuildJump
		dc.w	.campaign-GameOptions_BuildJump
		dc.w	.twop-GameOptions_BuildJump
		dc.w	.common-GameOptions_BuildJump
.home:
		lea	(GameOptions_HomeText).l,a1
		lea	(GameOptions_HomeLines).l,a2
		moveq	#GOHome_Rows-1,d1
		bra.w	GameOptions_WriteList
.music:
		lea	(GameOptions_MusicText).l,a1
		lea	(GameOptions_MusicLines).l,a2
		moveq	#GOMusic_Rows-1,d1
		bra.w	GameOptions_WriteList
.driver:
		lea	(GameOptions_DriverText).l,a1
		lea	(GameOptions_DriverLines).l,a2
		moveq	#GODriver_Rows-1,d1
		bra.w	GameOptions_WriteList
.campaign:
		bra.w	GameOptions_BuildPicker
.twop:
		bra.w	GameOptions_BuildPicker
.common:
		lea	(GameOptions_CommonHint).l,a1
		moveq	#10,d4
		bsr.w	GameOptions_WriteCentered
		lea	(GameOptions_BackOnly).l,a1
		lea	(GameOptions_BackLine).l,a2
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
		bsr.w	GameOptions_StampDynamic
		bra.w	GameOptions_UploadPlane

GameOptions_WriteCentered:
		; a1 = levselstr, d4 = row
		moveq	#0,d2
		move.b	(a1)+,d2		; length-1
		move.w	d2,d0
		addq.w	#1,d0			; length
		move.w	#40,d1
		sub.w	d0,d1
		lsr.w	#1,d1			; start col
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

GameOptions_BuildPicker:
		lea	(GameOptions_ChooseLabel).l,a1
		moveq	#6,d4
		bsr.w	GameOptions_WriteCentered
		bsr.w	GameOptions_StampDynamic
		lea	(GameOptions_PickerRows).l,a1
		lea	(GameOptions_PickerLines).l,a2
		moveq	#2,d1			; Version, Drum Kit labels (name stamped dynamically)
		bsr.w	GameOptions_WriteListPartial
		lea	(GameOptions_BackOnly).l,a1
		lea	(GameOptions_PickerBackLine).l,a2
		moveq	#0,d1
		bsr.w	GameOptions_WriteListPartial
		bra.w	GameOptions_UploadPlane

GameOptions_WriteListPartial:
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

GameOptions_UploadPlane:
		move	#$2700,sr
		move.w	#$8F02,(VDP_control_port).l
		lea	(RAM_start).l,a1
		move.l	#vdpComm(VRAM_Plane_A_Name_Table,VRAM,WRITE),d0
		moveq	#40-1,d1
		moveq	#28-1,d2
		jsr	(Plane_Map_To_VRAM).l
		move	#$2300,sr
		rts

; ---------------------------------------------------------------------------
; Controls. Returns d0=0 stay, 1 change page (rebuild), 2 exit Game Options.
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
		; d2 = row count. Uses Sound_options_cursor. Returns nothing.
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
		beq.w	GameOptions_HomeTest
		cmpi.b	#GOHome_Back,d0
		beq.w	GameOptions_HomeBack
		; B leaves from any non-test row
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
		bne.s	.stub
		move.b	#GOPage_Driver,(Game_options_page).w
		moveq	#1,d0
		rts
.stub:
		; Gameplay / SFX no-op
.none:
		moveq	#0,d0
		rts

GameOptions_HomeTest:
		btst	#button_start,d1
		beq.s	.adj
		moveq	#2,d0
		rts
.adj:
		bsr.w	GameOptions_SoundTest
		moveq	#0,d0
		rts

GameOptions_HomeBack:
		move.b	d1,d3
		andi.b	#button_A_mask|button_B_mask|button_start_mask,d3
		beq.s	.none
		moveq	#2,d0
		rts
.none:
		moveq	#0,d0
		rts

GameOptions_CtrlMusic:
		moveq	#GOMusic_Rows,d2
		bsr.w	GameOptions_MoveCursor
		move.b	(Ctrl_1_pressed).w,d1
		moveq	#0,d0
		move.b	(Sound_options_cursor).w,d0
		cmpi.b	#GOMusic_Test,d0
		beq.w	GameOptions_MusicTest
		cmpi.b	#GOMusic_Back,d0
		beq.w	GameOptions_MusicBack
		btst	#button_B,d1
		beq.s	.open
		bsr.w	GameOptions_SaveMusicPage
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
		move.b	#GOPage_Common,(Game_options_page).w
		moveq	#1,d0
		rts
.none:
		moveq	#0,d0
		rts

GameOptions_MusicTest:
		btst	#button_start,d1
		beq.s	.adj
		bsr.w	GameOptions_SaveMusicPage
		move.b	#GOPage_Home,(Game_options_page).w
		moveq	#1,d0
		rts
.adj:
		bsr.w	GameOptions_SoundTest
		moveq	#0,d0
		rts

GameOptions_MusicBack:
		move.b	d1,d3
		andi.b	#button_A_mask|button_B_mask|button_start_mask,d3
		beq.s	.none
		bsr.w	GameOptions_SaveMusicPage
		move.b	#GOPage_Home,(Game_options_page).w
		moveq	#1,d0
		rts
.none:
		moveq	#0,d0
		rts

GameOptions_SaveMusicPage:
		rts

GameOptions_CtrlDriver:
		moveq	#GODriver_Rows,d2
		bsr.w	GameOptions_MoveCursor
		move.b	(Ctrl_1_pressed).w,d1
		; Start leaves from any row
		btst	#button_start,d1
		beq.s	.notstart
		bsr.w	GameOptions_SaveDriverPage
		move.b	#GOPage_Home,(Game_options_page).w
		moveq	#1,d0
		rts
.notstart:
		moveq	#0,d0
		move.b	(Sound_options_cursor).w,d0
		cmpi.b	#GODriver_Test,d0
		beq.w	GameOptions_DriverTest
		cmpi.b	#GODriver_Back,d0
		beq.w	GameOptions_DriverBack
		btst	#button_B,d1
		beq.s	.adj
		bsr.w	GameOptions_SaveDriverPage
		move.b	#GOPage_Home,(Game_options_page).w
		moveq	#1,d0
		rts
.adj:
		bsr.w	GameOptions_DriverAdjust
		moveq	#0,d0
		rts

GameOptions_DriverTest:
		bsr.w	GameOptions_SoundTest
		moveq	#0,d0
		rts

GameOptions_DriverBack:
		move.b	d1,d3
		andi.b	#button_A_mask|button_B_mask,d3
		beq.s	.none
		bsr.w	GameOptions_SaveDriverPage
		move.b	#GOPage_Home,(Game_options_page).w
		moveq	#1,d0
		rts
.none:
		moveq	#0,d0
		rts

GameOptions_SaveDriverPage:
		; Lasting fields are flushed by DriverOptions_Save on full exit;
		; also save here so leaving to Home persists them.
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
		; Rows 0-9: channel enables
		lea	(Clone_Driver_RAM+SMPS_RAM.v_smps_ch_enable).w,a1
		cmpi.b	#GODriver_DAC,d0
		beq.s	.dac
		cmpi.b	#GODriver_PSG1,d0
		bhs.s	.toggle			; rows 7-9 already match enable indices 7-9
		; FM1-6 rows 0-5 → enable indices 1-6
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
		lea	(Clone_Driver_RAM+SMPS_RAM.v_smps_no_attack).w,a1
		bra.s	.flip
.delay:
		lea	(Clone_Driver_RAM+SMPS_RAM.v_smps_delay_frame).w,a1
.flip:
		eori.b	#1,(a1)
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
		; Up/Down wraps focus among picker/version/kit/back
		move.b	(Ctrl_1_pressed).w,d1
		andi.b	#button_up_mask|button_down_mask,d1
		bne.s	.movefocus
		subq.w	#1,(Level_select_repeat).w
		bpl.s	.focusdone
.movefocus:
		move.w	#$B,(Level_select_repeat).w
		move.b	(Ctrl_1).w,d1
		andi.b	#button_up_mask|button_down_mask,d1
		beq.s	.focusdone
		moveq	#0,d0
		move.b	(Sound_options_cursor).w,d0
		btst	#button_up,d1
		beq.s	.fdown
		subq.b	#1,d0
		bcc.s	.fdown
		moveq	#GOFocus_Count-1,d0
.fdown:
		btst	#button_down,d1
		beq.s	.fstore
		addq.b	#1,d0
		cmpi.b	#GOFocus_Count,d0
		blo.s	.fstore
		moveq	#0,d0
.fstore:
		move.b	d0,(Sound_options_cursor).w
.focusdone:
		move.b	(Ctrl_1_pressed).w,d1
		moveq	#0,d0
		move.b	(Sound_options_cursor).w,d0
		cmpi.b	#GOFocus_Back,d0
		beq.w	GameOptions_PickerBack
		cmpi.b	#GOFocus_Version,d0
		beq.w	GameOptions_PickerVersion
		cmpi.b	#GOFocus_Kit,d0
		beq.w	GameOptions_PickerKit
		; Level name focus
		bra.w	GameOptions_PickerLevel

GameOptions_PickerBack:
		move.b	d1,d3
		andi.b	#button_A_mask|button_B_mask|button_start_mask,d3
		beq.s	.none
		bsr.w	GameOptions_SavePickerPage
		move.b	#GOPage_Music,(Game_options_page).w
		moveq	#1,d0
		rts
.none:
		moveq	#0,d0
		rts

GameOptions_PickerVersion:
		btst	#button_A,d1
		bne.s	.unused
		btst	#button_C,d1
		bne.w	GameOptions_PickerPlay
		move.b	d1,d3
		andi.b	#button_B_mask|button_start_mask,d3
		beq.s	.lr
		bsr.w	GameOptions_SavePickerPage
		move.b	#GOPage_Music,(Game_options_page).w
		moveq	#1,d0
		rts
.lr:
		; Left/Right no-op (Default only)
.unused:
		moveq	#0,d0
		rts

GameOptions_PickerKit:
		btst	#button_A,d1
		bne.s	.unused
		btst	#button_C,d1
		bne.w	GameOptions_PickerPlay
		move.b	d1,d3
		andi.b	#button_B_mask|button_start_mask,d3
		beq.s	.cycle
		bsr.w	GameOptions_SavePickerPage
		move.b	#GOPage_Music,(Game_options_page).w
		moveq	#1,d0
		rts
.cycle:
		andi.b	#button_left_mask|button_right_mask,d1
		beq.s	.unused
		bsr.w	GameOptions_CurrentKitPtr	; a1 = kit byte
		moveq	#0,d0
		move.b	(a1),d0
		cmpi.b	#DACKit__Last,d0
		bls.s	.known
		moveq	#DACKit_S3K,d0
.known:
		btst	#button_left,(Ctrl_1_pressed).w
		beq.s	.right
		; S3K <- S2 <- S1P <- S3K : Prev table for S3K,S2,S1P order
		subq.b	#1,d0
		bcc.s	.right
		moveq	#DACKit__Last,d0
.right:
		btst	#button_right,(Ctrl_1_pressed).w
		beq.s	.store
		addq.b	#1,d0
		cmpi.b	#DACKit__Last+1,d0
		blo.s	.store
		moveq	#0,d0
.store:
		move.b	d0,(a1)
		move.b	d0,(DAC_DrumKit).w		; apply immediately
.unused:
		moveq	#0,d0
		rts

GameOptions_PickerLevel:
		btst	#button_start,d1
		beq.s	.notstart
		bsr.w	GameOptions_SavePickerPage
		move.b	#GOPage_Music,(Game_options_page).w
		moveq	#1,d0
		rts
.notstart:
		btst	#button_C,d1
		bne.w	GameOptions_PickerPlay
		btst	#button_A,d1
		bne.w	GameOptions_PickerZoneFwd
		btst	#button_B,d1
		bne.w	GameOptions_PickerZoneBack
		andi.b	#button_left_mask|button_right_mask,d1
		beq.s	.none
		moveq	#0,d0
		move.b	(Game_options_index).w,d0
		btst	#button_left,(Ctrl_1_pressed).w
		beq.s	.right
		tst.b	d0
		beq.s	.none
		subq.b	#1,d0
		bra.s	.store
.right:
		bsr.w	GameOptions_PickerMax
		cmp.b	d1,d0
		bhs.s	.none
		addq.b	#1,d0
.store:
		move.b	d0,(Game_options_index).w
		bsr.w	GameOptions_NoteAct
.none:
		moveq	#0,d0
		rts

GameOptions_PickerPlay:
		bsr.w	GameOptions_ApplyCurrentKit
		bsr.w	GameOptions_CurrentMusicId
		jsr	(Play_Music).l
		moveq	#0,d0
		rts

GameOptions_PickerMax:
		; returns max index in d1
		cmpi.b	#GOPage_Twop,(Game_options_page).w
		beq.s	.twop
		moveq	#GOCampaign_Count-1,d1
		rts
.twop:
		moveq	#GOTwop_Count-1,d1
		rts

GameOptions_CurrentKitPtr:
		; a1 -> Song_Kit_Table entry for current picker index
		moveq	#0,d0
		move.b	(Game_options_index).w,d0
		cmpi.b	#GOPage_Twop,(Game_options_page).w
		bne.s	.cam
		addi.w	#GOCampaign_Count,d0
.cam:
		lea	(Song_Kit_Table).w,a1
		lea	(a1,d0.w),a1
		rts

GameOptions_ApplyCurrentKit:
		bsr.s	GameOptions_CurrentKitPtr
		move.b	(a1),d0
		cmpi.b	#DACKit__Last,d0
		bls.s	.ok
		moveq	#DACKit_S3K,d0
.ok:
		move.b	d0,(DAC_DrumKit).w
		rts

GameOptions_CurrentMusicId:
		; d0 = music id
		moveq	#0,d0
		move.b	(Game_options_index).w,d0
		cmpi.b	#GOPage_Twop,(Game_options_page).w
		beq.s	.twop
		lea	(GameOptions_CampaignMusic).l,a0
		move.b	(a0,d0.w),d0
		rts
.twop:
		lea	(GameOptions_TwopMusic).l,a0
		move.b	(a0,d0.w),d0
		rts

GameOptions_NoteAct:
		; Remember act when on LRZ/DEZ act 1/2
		cmpi.b	#GOPage_Twop,(Game_options_page).w
		beq.s	.done
		moveq	#0,d0
		move.b	(Game_options_index).w,d0
		lea	(GameOptions_CampaignZones).l,a0
		move.b	(a0,d0.w),d1		; zone id nibble / act
		; table stores zone*2+act marker - see data
.done:
		rts

GameOptions_PickerZoneFwd:
GameOptions_PickerZoneBack:
		; Simplified zone step: jump by +/- looking at zone bytes
		moveq	#1,d3
		btst	#button_B,(Ctrl_1_pressed).w
		beq.s	.fwd
		moveq	#-1,d3
.fwd:
		cmpi.b	#GOPage_Twop,(Game_options_page).w
		beq.w	.twopzone
		moveq	#0,d0
		move.b	(Game_options_index).w,d0
		lea	(GameOptions_CampaignZones).l,a0
		move.b	(a0,d0.w),d1		; zone code
		move.b	d1,d2
		lsr.b	#4,d2			; act in high? we'll use parallel act table
		lea	(GameOptions_CampaignActs).l,a1
		move.b	(a1,d0.w),d4		; act 0/1/2
		; update remembered
		cmpi.b	#9,d1			; LRZ=9
		beq.s	.rem
		cmpi.b	#11,d1			; DEZ=11
		bne.s	.norem
.rem:
		cmpi.b	#1,d4
		blo.s	.norem
		cmpi.b	#2,d4
		bhi.s	.norem
		move.b	d4,(Game_options_remembered_act).w
.norem:
		; find next/prev index with different zone
		move.w	d0,d5
.seek:
		add.b	d3,d5
		cmpi.b	#GOCampaign_Count,d5
		bhs.s	.clamp
		tst.b	d5
		bmi.s	.clamp
		move.b	(a0,d5.w),d6
		cmp.b	d1,d6
		beq.s	.seek
		; prefer same act
		move.b	(Game_options_remembered_act).w,d7
		; if next zone has act 0 only, take it
		move.b	(a1,d5.w),d4
		beq.s	.take
		cmp.b	d7,d4
		beq.s	.take
		; try sibling index +/-1 same zone
		move.w	d5,d6
		addq.w	#1,d6
		cmpi.w	#GOCampaign_Count,d6
		bhs.s	.take
		move.b	(a0,d6.w),d2
		move.b	(a0,d5.w),d4
		cmp.b	d4,d2
		bne.s	.take
		move.b	(a1,d6.w),d4
		cmp.b	d7,d4
		bne.s	.take
		move.w	d6,d5
.take:
		move.b	d5,(Game_options_index).w
.clamp:
		moveq	#0,d0
		rts
.twopzone:
		; 2P: each entry is its own zone; A/B step like Left/Right without wrap
		moveq	#0,d0
		move.b	(Game_options_index).w,d0
		add.b	d3,d0
		bmi.s	.done2
		cmpi.b	#GOTwop_Count,d0
		bhs.s	.done2
		move.b	d0,(Game_options_index).w
.done2:
		moveq	#0,d0
		rts

GameOptions_SavePickerPage:
		; Persist song kits now (also on full exit).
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

; ---------------------------------------------------------------------------
GameOptions_StampDynamic:
		moveq	#0,d0
		move.b	(Game_options_page).w,d0
		cmpi.b	#GOPage_Home,d0
		beq.w	.stampTestHome
		cmpi.b	#GOPage_Music,d0
		beq.w	.stampTestMusic
		cmpi.b	#GOPage_Driver,d0
		beq.w	.stampDriver
		cmpi.b	#GOPage_Campaign,d0
		beq.w	.stampPicker
		cmpi.b	#GOPage_Twop,d0
		beq.w	.stampPicker
		rts

.stampTestHome:
		moveq	#GOHome_Test,d0
		lea	(GameOptions_HomeLines).l,a2
		bra.w	GameOptions_StampSoundTestAt

.stampTestMusic:
		moveq	#GOMusic_Test,d0
		lea	(GameOptions_MusicLines).l,a2
		bra.w	GameOptions_StampSoundTestAt

.stampDriver:
		; Stamp ON/OFF for channel enables and flags, then sound test
		lea	(Clone_Driver_RAM+SMPS_RAM.v_smps_ch_enable).w,a3
		; rows 0-4 FM1-5 → enable 1-5
		moveq	#0,d4
.fm:
		move.b	1(a3,d4.w),d0
		andi.b	#1,d0
		move.w	d4,d5
		bsr.w	GameOptions_StampOnOffDriver
		addq.w	#1,d4
		cmpi.w	#5,d4
		blo.s	.fm
		; FM6 row 5 → enable 6
		move.b	6(a3),d0
		andi.b	#1,d0
		moveq	#5,d5
		bsr.w	GameOptions_StampOnOffDriver
		; DAC row 6 → enable 0
		move.b	(a3),d0
		andi.b	#1,d0
		moveq	#6,d5
		bsr.w	GameOptions_StampOnOffDriver
		; PSG1-3 rows 7-9 → enable 7-9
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

.stampPicker:
		; Centered level name on row 8
		bsr.w	GameOptions_ClearNameSlot
		bsr.w	GameOptions_CurrentName
		moveq	#8,d4
		bsr.w	GameOptions_WriteCentered
		; Version value Default
		lea	(GameOptions_DefaultName).l,a0
		moveq	#12,d0			; Version row
		bsr.w	GameOptions_ValueAtRow
		bsr.w	GameOptions_Copy7
		; Kit value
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
		moveq	#14,d0			; Kit row
		bsr.w	GameOptions_ValueAtRow
		bsr.w	GameOptions_Copy3
		rts

GameOptions_ClearNameSlot:
		; Clear a wide band on row 8 for the centered name
		moveq	#8,d0
		mulu.w	#40*2,d0
		lea	(RAM_start).l,a3
		lea	(a3,d0.w),a3
		moveq	#40-1,d1
.clr:
		clr.w	(a3)+
		dbf	d1,.clr
		rts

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
		; d0 = 0/1, d5 = driver row index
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
		; d0 = row index into a2 line table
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
		; d0 = nametable row. Returns a1 at value column.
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
GameOptions_DrawAll:
		bsr.w	GameOptions_ClampPage
		cmpi.b	#GOPage_Campaign,d0
		beq.s	.picker
		cmpi.b	#GOPage_Twop,d0
		beq.s	.picker
		cmpi.b	#GOPage_Common,d0
		beq.s	.common
		move.w	d0,d1
		add.w	d0,d0
		lea	(GameOptions_LineTablePtrs).l,a0
		movea.l	(a0,d0.w),a2
		lea	(GameOptions_RowCounts).l,a3
		move.b	(a3,d1.w),d5
		beq.s	.done
		subq.b	#1,d5
.row:
		moveq	#0,d4
		move.b	(a2)+,d4
		movem.l	d5/a2,-(sp)
		bsr.w	GameOptions_DrawRow
		movem.l	(sp)+,d5/a2
		dbf	d5,.row
.done:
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
		movem.l	d5/a2,-(sp)
		bsr.w	GameOptions_DrawRow
		movem.l	(sp)+,d5/a2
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
		blo.s	.focusok
		moveq	#0,d0
		move.b	d0,(Sound_options_cursor).w
.focusok:
		lea	(GameOptions_PickerFocusRows).l,a0
		move.b	(a0,d0.w),d4
		andi.w	#$FF,d4
		; fall through

; d3 = palette, d4 = row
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
; Data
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

	save
	codepage LEVELSELECT
GameOptions_TitleHome:		levselstr "GAME OPTIONS"
GameOptions_TitleMusic:		levselstr "MUSIC OPTIONS"
GameOptions_TitleDriver:		levselstr "SOUND DRIVER OPTIONS"
GameOptions_TitleCampaign:	levselstr "CAMPAIGN MUSIC OPTIONS"
GameOptions_TitleTwop:		levselstr "2P LEVEL MUSIC OPTIONS"
GameOptions_TitleCommon:		levselstr "COMMON THEME OPTIONS"
GameOptions_ChooseLabel:		levselstr "CHOOSE A LEVEL:"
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

; Campaign names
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

; Zone ids for zone-step (0=AIZ ... 12=DDZ), acts 0/1/2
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
