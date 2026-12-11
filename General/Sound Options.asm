; ---------------------------------------------------------------------------
; Game Options — one page on the stock Sound Options open/draw path.
; S3&K / Complete only.
;
; Rows: Music Event: <name>, Version, Drum Kit (per shared picker index),
;       Enable FM6, Z80 No Attack, Delay First Frame, Z80 DAC Interrupts,
;       Comp Title Card, Sound Test, Back.
; Campaign + 2P share one picker. Kits: Song_Kit_Table ↔ FeRAM.
; ---------------------------------------------------------------------------

SoundOpt_Level = 0
SoundOpt_Version = 1
SoundOpt_Kit = 2
SoundOpt_FM6 = 3
SoundOpt_NoAttack = 4
SoundOpt_Delay = 5
    if SMPS_Z80DACInterrupts
SoundOpt_DACInt = 6
SoundOpt_TitleCard = 7
SoundOpt_SoundTest = 8
SoundOpt_Back = 9
SoundOpt_Rows = 10
    else
SoundOpt_TitleCard = 6
SoundOpt_SoundTest = 7
SoundOpt_Back = 8
SoundOpt_Rows = 9
    endif

; Each row is centered on the 40-column plane: start = (40 - width) / 2.
; An odd width leaves the extra blank column on the right. Width is the
; label plus, when the row has a value, one blank cell and that value.
; Music names and version strings use the text on screen, so the line
; stays centered as those change. A later row stays centered if it is
; drawn with SoundOptions_PlaceRow (its label in SoundOptions_Text, value
; length in d1) or that same formula. Do not pin a column.
SoundOpt_PlaneWidth = 40
	if strlen("DELAY FIRST FRAME:")+1+3>SoundOpt_PlaneWidth
		fatal "Game Options row does not fit the plane"
	endif
	if strlen("Z80 DAC INTERRUPTS:")+1+3>SoundOpt_PlaneWidth
		fatal "Z80 DAC interrupts row does not fit the plane"
	endif
	if strlen("COMP TITLE CARD:")+1+3>SoundOpt_PlaneWidth
		fatal "Comp Title Card does not fit the plane"
	endif
	if strlen("MUSIC TRACK: ")+strlen("LAVA REEF 2 * HPZ")>SoundOpt_PlaneWidth
		fatal "Music Track row does not fit the plane"
	endif
	if strlen("MUSIC TRACK: ")+strlen("SPECIAL STAGE")>SoundOpt_PlaneWidth
		fatal "Special Stage name does not fit the plane"
	endif
	if strlen("MUSIC VERSION:")+1+strlen("Flintstones")>SoundOpt_PlaneWidth
		fatal "Version row does not fit the plane"
	endif
	if strlen("MUSIC VERSION:")+1+strlen("S3D Boss 1")>SoundOpt_PlaneWidth
		fatal "S3D Boss version name does not fit the plane"
	endif
	if strlen("MUSIC VERSION:")+1+strlen("S3D")>SoundOpt_PlaneWidth
		fatal "S3D version name does not fit the plane"
	endif
SoundOpt_DefaultNameLen = 7

GOCampaign_Count = 24
GOTwop_Count = 5
GOLevel_Count = GOCampaign_Count+GOTwop_Count	; 29
; 0–12 campaign, 13–17 2P, then one zone per jingle/slot row,
; then one zone per S3D act pair (Green Grove through Panic Puppet).
GOZone_Last = 17+PickerExtra+(S3D_TrackCount/2)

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
		bsr.w	SoundOptions_BiasScroll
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
		bsr.w	SoundOptions_BiasScroll
		jsr	(Pal_FadeFromBlack).l

SoundOptions_Main:
		move.b	#VInt_ID_16,(V_int_routine).w
		jsr	(Wait_VSync).l
		; Nametable writes stay inside vblank. StampValues updates RAM
		; afterwards, so the next vblank shows a finished row.
		move	#$2700,sr
		moveq	#palette_line_0,d3
		bsr.w	SoundOptions_DrawAll
		move.w	#palette_line_3,d3
		bsr.w	SoundOptions_DrawSelected
		move	#$2300,sr
		bsr.w	SoundOptions_Controls
		move.b	(Ctrl_1_pressed).w,d0
		btst	#button_start,d0
		beq.s	.checkb
		cmpi.b	#SoundOpt_Back,(Sound_options_cursor).w
		beq.w	SoundOptions_Exit

.checkb:
		btst	#button_B,d0
		beq.s	SoundOptions_Draw
		; Music Event row: B = zone-step back (handled in LevelNav).
		; Sound Test: B = −$10 (stock). Otherwise B leaves.
		cmpi.b	#SoundOpt_Level,(Sound_options_cursor).w
		beq.s	SoundOptions_Draw
		cmpi.b	#SoundOpt_SoundTest,(Sound_options_cursor).w
		beq.s	SoundOptions_Draw
		bra.w	SoundOptions_Exit

SoundOptions_Draw:
		bsr.w	SoundOptions_StampValues
		lea	(AniPLC_SONICMILES).l,a2
		jsr	(AnimateTiles_DoAniPLC).l
		bra.w	SoundOptions_Main
; ---------------------------------------------------------------------------

SoundOptions_Exit:
		; Do not force the S3K kit. A song that keeps playing keeps the
		; kit it started with. The next BGM start (title, after the Sega
		; logo) loads that song's own row.
		; Title screen and level select both fade this plane out after
		; we return. Clearing the 4px bias first makes the rows jump up
		; on the first fade frame. Fade while the bias is still loaded,
		; then drop it once the palette is black. Start on Back and B
		; on every other leaving row share this path. C does not leave.
		jsr	(Pal_FadeToBlack).l
		clr.l	(V_scroll_value).w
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
; Reload Song_Kit_Table from FeRAM on every open; never copy into DAC_DrumKit
; here (DAC sync is C-play / kit audition only).
SoundOptions_InitState:
		clr.b	(Sound_options_cursor).w
		; Angel Island 1. The picker index is not saved, so a value that
		; used to land on Main Menu opens here.
		clr.b	(Game_options_level_index).w
		move.b	#1,(Game_options_remembered_act).w
		jsr	(DriverOptions_Load).l
		bra.w	SoundOptions_InitSongKits

; =============== S U B R O U T I N E =======================================

; Fill invalid kit slots with S3K after FeRAM load (or cold soft-RAM).
SoundOptions_InitSongKits:
		lea	(Song_Kit_Table).w,a1
		moveq	#SongKit_Count-1,d1
.fill:
		move.b	(a1),d0
		cmpi.b	#DACKit__Last,d0
		bls.s	.next
		move.b	#DACKit_S3K,(a1)
.next:
		addq.w	#1,a1
		dbf	d1,.fill
		rts

; Copy Song_Kit_Table[level] → DAC_DrumKit for audition / C-play only.
SoundOptions_SyncLiveKit:
		bsr.w	SoundOptions_KitPtr
		move.b	(a1),(DAC_DrumKit).w
		rts

; =============== S U B R O U T I N E =======================================

; d0 = music id (byte). Preserves d0-d3/a0-a1.
; Called when a BGM starts. Sound_kit_hold means the menu already stored
; this start's kit and Sound_playing_event (C-play, or a music sound test).
; Otherwise the first picker row with this id supplies both, so title,
; Data Select, Competition, and the level themes each keep their own kit.
; An id with no row leaves the kit alone and sets the event to $FF.
; Yellow Desert is a kit byte with no row, so its event stays $FF.
Apply_LevelSongKit:
		movem.l	d0-d3/a0-a1,-(sp)
		tst.b	(Sound_kit_hold).w
		beq.s	.resolve
		clr.b	(Sound_kit_hold).w
		bra.s	.done
.resolve:
		bsr.w	SoundOptions_ResolveKit
		move.b	d2,(DAC_DrumKit).w
.done:
		movem.l	(sp)+,d0-d3/a0-a1
		rts

; d0 = music id. Clobbers d0-d3/a0-a1. Kit byte comes back in d2.
; Writes Sound_playing_event. An unknown id returns the live kit.
SoundOptions_ResolveKit:
		move.b	d0,d1
		lea	(SoundOptions_LevelMusic).l,a0
		moveq	#0,d0
		moveq	#SongKit_Count-1,d3
.level:
		cmp.b	(a0,d0.w),d1
		beq.s	.levelhit
		addq.w	#1,d0
		dbf	d3,.level
	if Sonic3_Complete
		lea	(SoundOptions_ExtraMusic).l,a0
		moveq	#0,d0
		moveq	#PickerExtra-1,d3
.extra:
		cmp.b	(a0,d0.w),d1
		beq.s	.extrahit
		addq.w	#1,d0
		dbf	d3,.extra
		cmpi.b	#$34,d1
		beq.s	.s3d
	endif
		st	(Sound_playing_event).w
		move.b	(DAC_DrumKit).w,d2
		bra.s	.clamp
.levelhit:
		cmpi.w	#GOLevel_Count,d0
		blo.s	.levelrow
		st	(Sound_playing_event).w
		bra.s	.levelkit
.levelrow:
		move.b	d0,(Sound_playing_event).w
.levelkit:
		lea	(Song_Kit_Table).w,a0
		move.b	(a0,d0.w),d2
		bra.s	.clamp
	if Sonic3_Complete
.extrahit:
		move.w	d0,d3
		addi.w	#GOLevel_Count,d3
		move.b	d3,(Sound_playing_event).w
		lsl.w	#2,d0
		lea	(SoundOptions_ExtraKit).l,a0
		movea.l	(a0,d0.w),a0
		move.b	(a0),d2
		bra.s	.clamp
.s3d:
		moveq	#0,d0
		move.b	(S3D_Track).w,d0
		cmpi.w	#S3D_TrackCount,d0
		blo.s	.s3dok
		moveq	#0,d0
.s3dok:
		move.w	d0,d3
		addi.w	#GOLevel_Count+PickerExtra,d3
		move.b	d3,(Sound_playing_event).w
		lea	(S3D_Kit_Table).w,a0
		move.b	(a0,d0.w),d2
	endif
.clamp:
		cmpi.b	#DACKit__Last,d2
		bls.s	.ok
		move.b	#DACKit_S3K,d2
.ok:
		rts

; d0 = sound id. If this id starts a BGM, remember which row that track
; is and tell Apply_LevelSongKit to keep the kit already in DAC_DrumKit.
SoundOptions_ArmHeldKit:
		move.w	d0,d1
		cmpi.w	#MusID__First,d1
		blo.s	.no
		cmpi.w	#$35,d1
		blo.s	.music
		cmpi.w	#mus_YellowDesert,d1
		bne.s	.no
.music:
		movem.l	d0-d3/a0-a1,-(sp)
		bsr.w	SoundOptions_ResolveKit
		movem.l	(sp)+,d0-d3/a0-a1
		st	(Sound_kit_hold).w
.no:
		rts

; =============== S U B R O U T I N E =======================================

SoundOptions_BuildPlane:
		lea	(RAM_start).l,a3
		move.w	#bytesToWcnt($28*$1C*2),d1

.clear:
		clr.w	(a3)+
		dbf	d1,.clear
		; StampValues centers every row, including the music line.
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
		cmpi.b	#SoundOpt_Level,d0
		beq.w	SoundOptions_LevelNav
		cmpi.b	#SoundOpt_Version,d0
		beq.w	SoundOptions_CycleVersion
		cmpi.b	#SoundOpt_Kit,d0
		beq.w	SoundOptions_CycleKit
		lea	(Clone_Driver_RAM+SMPS_RAM.v_smps_enable_fm6).w,a1
		cmpi.b	#SoundOpt_FM6,d0
		beq.s	SoundOptions_Flip
		lea	(Clone_Driver_RAM+SMPS_RAM.v_smps_no_attack).w,a1
		cmpi.b	#SoundOpt_NoAttack,d0
		beq.s	SoundOptions_Flip
		lea	(Clone_Driver_RAM+SMPS_RAM.v_smps_delay_frame).w,a1
		cmpi.b	#SoundOpt_Delay,d0
		beq.s	SoundOptions_Flip
    if SMPS_Z80DACInterrupts
		lea	(Clone_Driver_RAM+SMPS_RAM.v_smps_z80_dac_int).w,a1
		cmpi.b	#SoundOpt_DACInt,d0
		beq.s	SoundOptions_Flip
    endif
		lea	(Comp_TitleCard).w,a1
		cmpi.b	#SoundOpt_TitleCard,d0
		beq.s	SoundOptions_Flip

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

; Left/Right step one entry and stop at the first and last row.
; A/B step one zone and stop at the first and last zone.
; Act 1/2 rows share one remembered act. Act 0 rows (SSZ, DDZ, 2P,
; each jingle and slot) leave that memory alone. C plays the row.
SoundOptions_LevelNav:
		move.b	(Ctrl_1_pressed).w,d1
		btst	#button_left,d1
		beq.s	.right
		tst.b	(Game_options_level_index).w
		beq.s	.right
		subq.b	#1,(Game_options_level_index).w
		bsr.w	SoundOptions_NoteAct
.right:
		btst	#button_right,d1
		beq.s	.a
		move.b	(Game_options_level_index).w,d0
		cmpi.b	#GOLevel_Count+PickerExtra+S3D_TrackCount-1,d0
		bhs.s	.a
		addq.b	#1,(Game_options_level_index).w
		bsr.w	SoundOptions_NoteAct
.a:
		move.b	(Ctrl_1_pressed).w,d1
		btst	#button_A,d1
		beq.s	.b
		moveq	#1,d3
		bsr.w	SoundOptions_StepZone
.b:
		move.b	(Ctrl_1_pressed).w,d1
		btst	#button_B,d1
		beq.s	.c
		moveq	#-1,d3
		bsr.w	SoundOptions_StepZone
.c:
		move.b	(Ctrl_1_pressed).w,d1
		btst	#button_C,d1
		beq.s	.done
		bsr.w	SoundOptions_PlayLevelMusic
.done:
		rts

; If the current entry is act 1/2, store it in the shared Remember Act.
; Act 0 (SSZ/DDZ/2P and every jingle/slot row) leaves the memory alone.
SoundOptions_NoteAct:
		moveq	#0,d0
		move.b	(Game_options_level_index).w,d0
		cmpi.b	#GOLevel_Count+PickerExtra+S3D_TrackCount,d0
		bhs.s	.done
		lea	(SoundOptions_LevelActs).l,a1
		move.b	(a1,d0.w),d0
		beq.s	.done
		move.b	d0,(Game_options_remembered_act).w
.done:
		rts

; d3 = +1 / −1. Jump to that zone. Stop at zone 0 and GOZone_Last
; without changing the row or the remembered act. Prefer the remembered
; act; act-0 zones keep the shared memory and land on their only row.
SoundOptions_StepZone:
		moveq	#0,d0
		move.b	(Game_options_level_index).w,d0
		lea	(SoundOptions_LevelZones).l,a0
		move.b	(a0,d0.w),d1
		add.b	d3,d1
		bmi.s	.stay
		cmpi.b	#GOZone_Last,d1
		bls.s	.seek
.stay:
		rts
.seek:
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
		lea	(SoundOptions_LevelActs).l,a1
		cmp.b	(a1,d0.w),d6
		beq.s	.got
.next:
		addq.w	#1,d0
		cmpi.w	#GOLevel_Count+PickerExtra+S3D_TrackCount,d0
		blo.s	.find
		tst.w	d2
		bmi.s	.done
		move.w	d2,d0
.got:
		move.b	d0,(Game_options_level_index).w
		bra.w	SoundOptions_NoteAct
.done:
		rts

; Left/right on Version. ICECAP 1/2 toggle Flintstones. SANDOPOLIS 1/2
; toggle Meta YDZ. Every other level ignores left/right. C still plays.
SoundOptions_CycleVersion:
		bsr.w	SoundOptions_VersionInfo
		tst.b	d2
		bmi.w	SoundOptions_PlayIfC
		move.b	(Ctrl_1_pressed).w,d1
		move.b	d1,d0
		andi.b	#button_left_mask|button_right_mask,d0
		beq.w	SoundOptions_PlayIfC
		cmpi.b	#2,d2
		bhs.s	.multi
		move.b	(a1),d0
		cmpi.b	#1,d0
		bls.s	.toggle
		moveq	#0,d0
.toggle:
		eori.b	#1,d0
		move.b	d0,(a1)
		bra.w	SoundOptions_PlayIfC
.multi:
		btst	#button_left,d1
		beq.s	.up
		subq.b	#1,(a1)
		bpl.w	SoundOptions_PlayIfC
		move.b	d3,(a1)
		bra.w	SoundOptions_PlayIfC
.up:
		addq.b	#1,(a1)
		cmp.b	(a1),d3
		bhs.w	SoundOptions_PlayIfC	; keep while value <= max; past max wraps to 0
		clr.b	(a1)
		bra.w	SoundOptions_PlayIfC

; d2.b = -1 if this level has no alternate, 0 Flintstones, 1 Meta YDZ.
; a1 → that act's version byte when d2 is not -1.
SoundOptions_VersionInfo:
	if Sonic3_Complete
		; Picker rows own the Version line. S3D zones have no version,
		; so a drum-kit byte or a sound-test id cannot rename that field.
		moveq	#0,d0
		move.b	(Game_options_level_index).w,d0
		cmpi.b	#GOLevel_Count,d0
		bhs.s	.pastzones
		cmpi.b	#8,d0
		beq.w	.icz1
		cmpi.b	#9,d0
		beq.w	.icz2
		cmpi.b	#16,d0
		beq.w	.soz1
		cmpi.b	#17,d0
		beq.w	.soz2
		bra.s	.soundid
.pastzones:
		subi.b	#GOLevel_Count,d0
		cmpi.b	#PickerExtra,d0
		bhs.w	.none
		move.w	d0,d1
		lea	(SoundOptions_ExtraMode).l,a0
		move.b	(a0,d0.w),d2
		bmi.w	.none
		lea	(SoundOptions_ExtraMax).l,a0
		move.b	(a0,d0.w),d3
		lsl.w	#2,d1
		lea	(SoundOptions_ExtraPtr).l,a0
		movea.l	(a0,d1.w),a1
		rts
.icz1:
		lea	(Song_Ver_ICZ1).w,a1
		moveq	#0,d2
		rts
.icz2:
		lea	(Song_Ver_ICZ2).w,a1
		moveq	#0,d2
		rts
.soz1:
		lea	(Song_Ver_SOZ1).w,a1
		moveq	#1,d2
		rts
.soz2:
		lea	(Song_Ver_SOZ2).w,a1
		moveq	#1,d2
		rts
.soundid:
		move.w	(Sound_test_sound).w,d0
		cmpi.b	#$18,d0
		beq.s	.bmini
		cmpi.b	#$19,d0
		beq.s	.bmain
		cmpi.b	#$30,d0
		beq.s	.bfinal
		cmpi.b	#$33,d0
		beq.s	.bcredits
		cmpi.b	#$32,d0
		beq.s	.bending
		cmpi.b	#$2F,d0
		beq.s	.bmenu
		cmpi.b	#$2D,d0
		beq.s	.bmenu
		cmpi.b	#$1C,d0
		beq.s	.bspecial
		cmpi.b	#$25,d0
		beq.s	.btitle
		cmpi.b	#$28,d0
		beq.s	.bcont
		cmpi.b	#$2C,d0
		beq.s	.binv
		cmpi.b	#$1F,d0
		beq.s	.bknux
		bra.w	.blevel
.bmini:
		lea	(S3D_BossMini).w,a1
		moveq	#7,d2
		moveq	#4,d3
		rts
.bmain:
		lea	(S3D_BossMain).w,a1
		moveq	#2,d2
		moveq	#3,d3
		rts
.bfinal:
		lea	(S3D_Final).w,a1
		moveq	#3,d2
		moveq	#1,d3
		rts
.bcredits:
		lea	(S3D_Credits).w,a1
		moveq	#10,d2
		moveq	#2,d3
		rts
.bending:
		lea	(S3D_Ending).w,a1
		moveq	#10,d2
		moveq	#2,d3
		rts
.bmenu:
		lea	(S3D_Menu).w,a1
		moveq	#6,d2
		moveq	#1,d3
		rts
.bspecial:
		lea	(S3D_Special).w,a1
		moveq	#12,d2
		moveq	#1,d3
		rts
.btitle:
		lea	(S3_Title).w,a1
		moveq	#8,d2
		moveq	#1,d3
		rts
.bcont:
		lea	(S3_Continue).w,a1
		moveq	#8,d2
		moveq	#1,d3
		rts
.binv:
		lea	(S3_Invinc).w,a1
		moveq	#10,d2
		moveq	#2,d3
		rts
.bknux:
		lea	(S3_Knuckles).w,a1
		moveq	#8,d2
		moveq	#1,d3
		rts
.blevel:
	endif
		moveq	#0,d0
		move.b	(Game_options_level_index).w,d0
		cmpi.b	#GOLevel_Count,d0
		blo.s	.levelver
		subi.b	#GOLevel_Count,d0
		cmpi.b	#Jingle_Count,d0
		bhs.s	.none
		lea	(Jingle_Ver_Table).w,a1
		adda.w	d0,a1
		moveq	#9,d2
		moveq	#0,d3
		rts
.levelver:
		cmpi.b	#8,d0
		bne.s	.not_icz1
		lea	(Song_Ver_ICZ1).w,a1
		moveq	#0,d2
		rts
.not_icz1:
		cmpi.b	#9,d0
		bne.s	.not_icz2
		lea	(Song_Ver_ICZ2).w,a1
		moveq	#0,d2
		rts
.not_icz2:
		cmpi.b	#16,d0
		bne.s	.not_soz1
		lea	(Song_Ver_SOZ1).w,a1
		moveq	#1,d2
		rts
.not_soz1:
		cmpi.b	#17,d0
		bne.s	.none
		lea	(Song_Ver_SOZ2).w,a1
		moveq	#1,d2
		rts
.none:
		; a1 must be a real byte. StampVersion treats d2 < 0 as Default,
		; and a stale pointer (often the drum-kit byte) must not be read.
		lea	(SoundOptions_NoVersion).l,a1
		moveq	#-1,d2
		rts

; Center "VERSION" with the name that is on screen (DEFAULT, Flintstones, …).
SoundOptions_StampVersion:
		bsr.w	SoundOptions_VersionInfo
		movea.l	a1,a0
		; Signed. cmp #2 / bhs treats -1 as "has a version" and then
		; prints Ending or S3 from whatever byte a1 still points at.
		tst.b	d2
		bmi.w	.default
		cmpi.b	#2,d2
		bhs.s	.s3d
		move.b	(a0),d0
		cmpi.b	#1,d0
		bne.s	.default
		tst.b	d2
		bne.s	.ydz
		lea	(SoundOptions_FlintName).l,a0
		moveq	#11-1,d1
		bra.w	.copy
.ydz:
		lea	(SoundOptions_YdzName).l,a0
		moveq	#8-1,d1
		bra.w	.copy
.default:
		lea	(SoundOptions_DefaultName).l,a0
		moveq	#SoundOpt_DefaultNameLen-1,d1
		bra.w	.copy
.s3d:
		move.b	(a0),d0
		cmpi.b	#10,d2
		beq.s	.s3dinv
		cmpi.b	#9,d2
		beq.w	.default
		cmpi.b	#7,d2
		beq.w	.miniboss
		cmpi.b	#8,d2
		beq.s	.s3bin
		cmpi.b	#2,d2
		beq.w	.boss
		cmpi.b	#6,d2
		beq.w	.s3dmenu
		tst.b	d0
		beq.w	.default
		cmpi.b	#3,d2
		beq.w	.final
		cmpi.b	#12,d2
		beq.s	.s3donly
		cmpi.b	#1,d0
		bne.s	.s3name
		cmpi.b	#5,d2
		bne.w	.default
		lea	(SoundOptions_EndingName).l,a0
		moveq	#6-1,d1
		bra.w	.copy
.s3donly:
		tst.b	d0
		beq.w	.default
		lea	(SoundOptions_S3DName).l,a0
		moveq	#3-1,d1
		bra.w	.copy
.s3dinv:
		tst.b	d0
		beq.w	.default
		cmpi.b	#1,d0
		beq.s	.s3name
		lea	(SoundOptions_S3DName).l,a0
		moveq	#3-1,d1
		bra.w	.copy
.s3bin:
		tst.b	d0
		beq.w	.default
.s3name:
		lea	(SoundOptions_S3Name).l,a0
		moveq	#2-1,d1
		bra.w	.copy
.miniboss:
		tst.b	d0
		beq.w	.default
		cmpi.b	#1,d0
		beq.s	.s3name
		subq.b	#1,d0
		bra.w	.boss
.final:
		lea	(SoundOptions_S3DName).l,a0
		moveq	#3-1,d1
		bra.w	.copy
.credits:
		lea	(SoundOptions_CreditsName).l,a0
		moveq	#7-1,d1
		bra.w	.copy
.s3dmenu:
		tst.b	d0
		beq.w	.default
		; 1 is the S3D menu theme. The name on screen is S3D.
		; The old level-select choice matched the S&K continue theme,
		; so it is no longer a value.
		cmpi.b	#1,d0
		bne.w	.default
		lea	(SoundOptions_S3DName).l,a0
		moveq	#3-1,d1
		bra.w	.copy
.boss:
		tst.b	d0
		beq.w	.default
		cmpi.b	#1,d0
		bne.s	.boss2
		lea	(SoundOptions_Boss1Name).l,a0
		moveq	#10-1,d1
		bra.w	.copy
.boss2:
		cmpi.b	#2,d0
		bne.s	.unused
		lea	(SoundOptions_Boss2Name).l,a0
		moveq	#10-1,d1
		bra.w	.copy
.unused:
		lea	(SoundOptions_UnusedName).l,a0
		moveq	#6-1,d1
.copy:
		addq.w	#1,d1			; PlaceRow wants the character count
		moveq	#SoundOpt_Version,d0
		bsr.w	SoundOptions_PlaceRow
		subq.w	#1,d1
.char:
		moveq	#0,d0
		move.b	(a0)+,d0
		move.w	d0,(a1)+
		dbf	d1,.char
		rts

; Cycle the highlighted row's kit. The live drums change only when that
; row is the song already playing. C-play still starts the row either way.
SoundOptions_CycleKit:
		bsr.w	SoundOptions_KitPtr
		moveq	#0,d0
		move.b	(a1),d0
		cmpi.b	#DACKit__Last,d0
		bls.s	.known
		moveq	#DACKit_S3K,d0
.known:
		move.b	(Ctrl_1_pressed).w,d1
		move.b	d1,d2
		andi.b	#button_left_mask|button_right_mask,d2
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
		move.b	(Game_options_level_index).w,d1
		cmp.b	(Sound_playing_event).w,d1
		bne.s	SoundOptions_PlayIfC
		move.b	d0,(DAC_DrumKit).w
SoundOptions_PlayIfC:
		move.b	(Ctrl_1_pressed).w,d1
		btst	#button_C,d1
		beq.s	.done
		bra.w	SoundOptions_PlayLevelMusic
.done:
		rts
; ---------------------------------------------------------------------------
; Right: S3K → HQ2 → S1P → S2P → S2 → S3K. Left is the reverse.
; Indexed by the stored id, not by the on-screen order.
; Stored ids stay 0 S3K, 1 S2, 2 S1P, 3 S2P. HQ2 is 4. Cleared RAM
; is 0, so the row still opens on S3K. Right of S3K is HQ2.
SoundOptions_KitNext:
		dc.b	DACKit_HQ2	; S3K → HQ2
		dc.b	DACKit_S3K	; S2  → S3K
		dc.b	DACKit_S2P	; S1P → S2P
		dc.b	DACKit_S12	; S2P → S2
		dc.b	DACKit_S1P	; HQ2 → S1P
	if (*-SoundOptions_KitNext)<>(DACKit__Last+1)
		fatal "SoundOptions_KitNext size"
	endif
		even
SoundOptions_KitPrev:
		dc.b	DACKit_S12	; S3K → S2
		dc.b	DACKit_S2P	; S2  → S2P
		dc.b	DACKit_HQ2	; S1P → HQ2
		dc.b	DACKit_S1P	; S2P → S1P
		dc.b	DACKit_S3K	; HQ2 → S3K
	if (*-SoundOptions_KitPrev)<>(DACKit__Last+1)
		fatal "SoundOptions_KitPrev size"
	endif
		even
; ---------------------------------------------------------------------------

; a1 → Song_Kit_Table[Game_options_level_index]
SoundOptions_KitPtr:
		moveq	#0,d0
		move.b	(Game_options_level_index).w,d0
		cmpi.b	#GOLevel_Count,d0
		blo.s	.campaign
		subi.b	#GOLevel_Count,d0
		cmpi.b	#PickerExtra,d0
		bhs.s	.s3dkits
		andi.w	#$FF,d0
		lsl.w	#2,d0
		lea	(SoundOptions_ExtraKit).l,a1
		movea.l	(a1,d0.w),a1
		rts
.s3dkits:
		subi.b	#PickerExtra,d0
		cmpi.b	#S3D_TrackCount,d0
		bhs.s	.campaign
		lea	(S3D_Kit_Table).w,a1
		lea	(a1,d0.w),a1
		rts
.campaign:
		moveq	#0,d0
		move.b	(Game_options_level_index).w,d0
		cmpi.b	#GOLevel_Count,d0
		blo.s	.ok
		moveq	#0,d0
.ok:
		lea	(Song_Kit_Table).w,a1
		lea	(a1,d0.w),a1
		rts

SoundOptions_PlayLevelMusic:
		bsr.w	SoundOptions_SyncLiveKit
		move.b	(Game_options_level_index).w,(Sound_playing_event).w
		st	(Sound_kit_hold).w
		moveq	#0,d0
		move.b	(Game_options_level_index).w,d0
		cmpi.b	#GOLevel_Count,d0
		blo.s	.level
		subi.b	#GOLevel_Count,d0
		cmpi.b	#PickerExtra,d0
		bhs.s	.s3dplay
		lea	(SoundOptions_ExtraMusic).l,a0
		move.b	(a0,d0.w),d0
		andi.w	#$FF,d0
		jmp	(Play_Music).l
.s3dplay:
		subi.b	#PickerExtra,d0
		move.b	d0,(S3D_Track).w
		moveq	#$34,d0
		jmp	(Play_Music).l
.level:
		lea	(SoundOptions_LevelMusic).l,a0
		move.b	(a0,d0.w),d0
		andi.w	#$FF,d0
		jmp	(Play_Music).l

; ---------------------------------------------------------------------------
SoundOptions_SoundTest:
		move.w	(Sound_test_sound).w,d0
		move.b	(Ctrl_1_pressed).w,d1
		btst	#button_left,d1
		beq.s	.right
		; Byte wrap: *00* left → *FF* (do not clamp to 0).
		subq.b	#1,d0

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
		; Audition with the Drum Kit for the current Choose A Level
		; index. A music id keeps that kit and notes which row the id is,
		; so the Drum Kit row updates live only when it is that row.
		bsr.w	SoundOptions_SyncLiveKit
		move.w	(Sound_test_sound).w,d0
		bsr.w	SoundOptions_ArmHeldKit
		jsr	(Play_Music).l

.done:
		rts

; =============== S U B R O U T I N E =======================================

SoundOptions_StampValues:
		bsr.w	SoundOptions_StampVersion
		bsr.w	SoundOptions_StampLevelName
		; Kit for the shared picker index (never the global DAC alone).
		bsr.w	SoundOptions_KitPtr
		moveq	#0,d0
		move.b	(a1),d0
		cmpi.b	#DACKit__Last,d0
		bls.s	.kitok
		moveq	#DACKit_S3K,d0
		move.b	d0,(a1)
.kitok:
		bsr.w	SoundOptions_NameOff
		lea	(DrumKit_Names).l,a0
		lea	(a0,d0.w),a0
		moveq	#SoundOpt_Kit,d0
		moveq	#3,d1
		bsr.w	SoundOptions_PlaceRow
		bsr.w	SoundOptions_Copy3
		; Enable FM6
		moveq	#0,d0
		move.b	(Clone_Driver_RAM+SMPS_RAM.v_smps_enable_fm6).w,d0
		andi.b	#1,d0
		bsr.w	SoundOptions_NameOff
		lea	(OnOff_Names).l,a0
		lea	(a0,d0.w),a0
		moveq	#SoundOpt_FM6,d0
		moveq	#3,d1
		bsr.w	SoundOptions_PlaceRow
		bsr.w	SoundOptions_Copy3
		; Z80 No Attack
		moveq	#0,d0
		move.b	(Clone_Driver_RAM+SMPS_RAM.v_smps_no_attack).w,d0
		andi.b	#1,d0
		bsr.w	SoundOptions_NameOff
		lea	(OnOff_Names).l,a0
		lea	(a0,d0.w),a0
		moveq	#SoundOpt_NoAttack,d0
		moveq	#3,d1
		bsr.w	SoundOptions_PlaceRow
		bsr.w	SoundOptions_Copy3
		; Delay First Frame
		moveq	#0,d0
		move.b	(Clone_Driver_RAM+SMPS_RAM.v_smps_delay_frame).w,d0
		andi.b	#1,d0
		bsr.w	SoundOptions_NameOff
		lea	(OnOff_Names).l,a0
		lea	(a0,d0.w),a0
		moveq	#SoundOpt_Delay,d0
		moveq	#3,d1
		bsr.w	SoundOptions_PlaceRow
		bsr.w	SoundOptions_Copy3
    if SMPS_Z80DACInterrupts
		; Z80 DAC interrupts
		moveq	#0,d0
		move.b	(Clone_Driver_RAM+SMPS_RAM.v_smps_z80_dac_int).w,d0
		andi.b	#1,d0
		bsr.w	SoundOptions_NameOff
		lea	(OnOff_Names).l,a0
		lea	(a0,d0.w),a0
		moveq	#SoundOpt_DACInt,d0
		moveq	#3,d1
		bsr.w	SoundOptions_PlaceRow
		bsr.w	SoundOptions_Copy3
    endif
		; Comp Title Card
		moveq	#0,d0
		move.b	(Comp_TitleCard).w,d0
		andi.b	#1,d0
		bsr.w	SoundOptions_NameOff
		lea	(OnOff_Names).l,a0
		lea	(a0,d0.w),a0
		moveq	#SoundOpt_TitleCard,d0
		moveq	#3,d1
		bsr.w	SoundOptions_PlaceRow
		bsr.w	SoundOptions_Copy3
		; Sound Test *XX*
		moveq	#SoundOpt_SoundTest,d0
		moveq	#4,d1
		bsr.w	SoundOptions_PlaceRow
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
		moveq	#SoundOpt_Back,d0
		moveq	#0,d1
		bra.w	SoundOptions_PlaceRow
; End of function SoundOptions_StampValues

; ---------------------------------------------------------------------------
; Center "MUSIC EVENT: " + the current name. Campaign names come from
; LevelSelectText; act digits are $11/$12. The whole line is cleared
; first so a shorter name does not leave the previous one behind.
SoundOptions_StampLevelName:
		bsr.w	SoundOptions_LevelNamePtr	; a1 = name, d5 = act tile or 0
		move.l	a1,-(sp)
		move.w	d5,-(sp)
		moveq	#0,d2
		move.b	(SoundOptions_MusicPrefix).l,d2
		addq.w	#1,d2				; prefix characters
		moveq	#0,d0
		move.b	(a1),d0
		addq.w	#1,d0				; name characters
		add.w	d0,d2
		tst.b	d5
		beq.s	.noact
		addq.w	#2,d2				; blank + act digit
.noact:
		bsr.w	SoundOptions_CenterCol		; d0 = column
		moveq	#0,d1
		move.b	(SoundOptions_Lines).l,d1
		mulu.w	#SoundOpt_PlaneWidth*2,d1
		lea	(RAM_start).l,a2
		adda.w	d1,a2
		lea	(SoundOpt_PlaneWidth*2)(a2),a4	; end cap
		moveq	#SoundOpt_PlaneWidth-1,d1
		moveq	#0,d3
.clr:
		move.w	d3,(a2)+
		dbf	d1,.clr
		lea	-(SoundOpt_PlaneWidth*2)(a2),a2
		add.w	d0,d0
		adda.w	d0,a2
		lea	(SoundOptions_MusicPrefix).l,a1
		bsr.w	SoundOptions_WriteLevSel
		move.w	(sp)+,d5
		movea.l	(sp)+,a1
		bsr.w	SoundOptions_WriteLevSel
		tst.b	d5
		beq.s	.done
		cmpa.l	a4,a2
		bhs.s	.done
		clr.w	(a2)+				; blank before the act
		cmpa.l	a4,a2
		bhs.s	.done
		moveq	#0,d0
		move.b	d5,d0
		move.w	d0,(a2)+
.done:
		rts

; a1 = length-prefixed name. d5.b = 0, or the LEVELSELECT '1'/'2' tile.
SoundOptions_LevelNamePtr:
		moveq	#0,d5
		moveq	#0,d0
		move.b	(Game_options_level_index).w,d0
		cmpi.b	#GOLevel_Count,d0
		blo.s	.indexok
		subi.b	#GOLevel_Count,d0
		cmpi.b	#PickerExtra,d0
		bhs.s	.s3drow
		andi.w	#$FF,d0
		lsl.w	#2,d0
		lea	(SoundOptions_ExtraNames).l,a0
		movea.l	(a0,d0.w),a1
		rts
.s3drow:
		subi.b	#PickerExtra,d0
		cmpi.b	#S3D_TrackCount,d0
		blo.s	.s3dname
		moveq	#0,d0
		bra.s	.indexok
.s3dname:
		andi.w	#$FF,d0
		lsl.w	#2,d0
		lea	(SoundOptions_S3DNames).l,a0
		movea.l	(a0,d0.w),a1
		rts
.indexok:
		cmpi.b	#GOCampaign_Count,d0
		bhs.s	.twop
		lea	(SoundOptions_LevSelAct).l,a0
		move.b	(a0,d0.w),d5
		lea	(SoundOptions_LevSelZone).l,a0
		moveq	#0,d4
		move.b	(a0,d0.w),d4
		cmpi.b	#$FF,d4
		beq.s	.lrz2hp
		lea	(LevelSelectText).l,a1
		bra.w	SoundOptions_SkipLevSel
.lrz2hp:
		lea	(Name_LRZ2HP).l,a1
		rts
.twop:
		; TwopNamePtrs is dc.l — index*4, not index*2.
		subi.b	#GOCampaign_Count,d0
		andi.w	#$FF,d0
		lsl.w	#2,d0
		lea	(SoundOptions_TwopNamePtrs).l,a0
		movea.l	(a0,d0.w),a1
		rts

; a1 → length-prefixed LEVELSELECT string. a2 → plane dest. a4 → end cap.
; Identical letter loop to LevelSelect .writeletter (d0 high byte stays 0).
SoundOptions_WriteLevSel:
		cmpa.l	a4,a2
		bhs.s	.done
		moveq	#0,d0
		moveq	#0,d2
		move.b	(a1)+,d2			; strlen-1
.writeletter:
		cmpa.l	a4,a2
		bhs.s	.done
		move.b	(a1)+,d0
		move.w	d0,(a2)+
		dbf	d2,.writeletter
.done:
		rts

; Advance a1 past d4 LevelSelectText entries (d4 = count to skip).
SoundOptions_SkipLevSel:
		tst.b	d4
		beq.s	.done
.skipone:
		moveq	#0,d2
		move.b	(a1)+,d2
.skipl:
		addq.l	#1,a1
		dbf	d2,.skipl
		subq.b	#1,d4
		bne.s	.skipone
.done:
		rts

; ---------------------------------------------------------------------------

SoundOptions_NameOff:
		move.w	d0,d1
		add.w	d0,d0
		add.w	d1,d0
		rts

; d2.w = content width. Returns d0.w = start column. Widths past the
; plane pin to column 0. Preserves d1–d7/a0–a6.
SoundOptions_CenterCol:
		moveq	#0,d0
		cmpi.w	#SoundOpt_PlaneWidth,d2
		bhs.s	.pin
		moveq	#SoundOpt_PlaneWidth,d0
		sub.w	d2,d0
		lsr.w	#1,d0
.pin:
		rts

; d0.w = row. Returns a0 at that row's length-prefixed label.
; Preserves d0. Clobbers d1/d2.
SoundOptions_LabelPtr:
		lea	(SoundOptions_Text).l,a0
		tst.w	d0
		beq.s	.got
		move.w	d0,d1
.skip:
		moveq	#0,d2
		move.b	(a0),d2
		addq.w	#2,d2			; length byte + characters
		adda.w	d2,a0
		subq.w	#1,d1
		bne.s	.skip
.got:
		rts

; d0.w = row. d1.w = value characters (0 = label only).
; Clears the row and writes its label, centered with the value field.
; Returns a1 at the first value cell when d1 != 0. Preserves d1/a0.
SoundOptions_PlaceRow:
		move.w	d1,-(sp)
		move.l	a0,-(sp)
		bsr.w	SoundOptions_LabelPtr
		moveq	#0,d2
		move.b	(a0)+,d2
		addq.w	#1,d2			; label characters
		move.w	d2,d3
		move.w	4(sp),d1
		beq.s	.full
		addq.w	#1,d2			; blank between label and value
		add.w	d1,d2
.full:
		move.w	d0,-(sp)		; row, CenterCol reuses d0
		bsr.w	SoundOptions_CenterCol
		move.w	(sp)+,d4
		lea	(SoundOptions_Lines).l,a1
		move.b	(a1,d4.w),d4
		andi.w	#$FF,d4
		mulu.w	#SoundOpt_PlaneWidth*2,d4
		lea	(RAM_start).l,a1
		adda.w	d4,a1
		moveq	#SoundOpt_PlaneWidth-1,d4
		moveq	#0,d1
.clr:
		move.w	d1,(a1)+
		dbf	d4,.clr
		lea	-(SoundOpt_PlaneWidth*2)(a1),a1
		add.w	d0,d0
		adda.w	d0,a1
		subq.w	#1,d3
		bcs.s	.wrote
.wchar:
		moveq	#0,d1
		move.b	(a0)+,d1
		move.w	d1,(a1)+
		dbf	d3,.wchar
.wrote:
		tst.w	4(sp)
		beq.s	.noval
		addq.w	#2,a1			; skip the blank cell
.noval:
		movea.l	(sp)+,a0
		move.w	(sp)+,d1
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

; Draw unselected rows white. Skip the cursor row so it is never painted
; white then yellow in the same frame (yellow/white flicker on level change
; and on the stuck Version row).
SoundOptions_DrawAll:
		moveq	#0,d6
		move.b	(Sound_options_cursor).w,d6
		cmpi.b	#SoundOpt_Rows,d6
		blo.s	.cursorok
		moveq	#0,d6
.cursorok:
		lea	(SoundOptions_Lines).l,a2
		moveq	#0,d5

.row:
		cmp.b	d6,d5
		beq.s	.skip
		moveq	#0,d4
		move.b	(a2,d5.w),d4
		movem.l	d5-d6,-(sp)
		bsr.w	SoundOptions_DrawRow
		movem.l	(sp)+,d5-d6
.skip:
		addq.w	#1,d5
		cmpi.w	#SoundOpt_Rows,d5
		blo.s	.row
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
; The whole visible line is copied so a centered row is drawn wherever
; its width puts it.
SoundOptions_DrawRow:
		move.w	d4,d0
		mulu.w	#SoundOpt_PlaneWidth*2,d0
		lea	(RAM_start).l,a1
		lea	(a1,d0.w),a1
		move.w	d4,d0
		lsl.w	#7,d0
		addi.w	#VRAM_Plane_A_Name_Table,d0
		lsl.l	#2,d0
		lsr.w	#2,d0
		ori.w	#vdpComm($0000,VRAM,WRITE)>>16,d0
		swap	d0
		move.l	d0,(VDP_control_port).l
		lea	(VDP_data_port).l,a6
		moveq	#SoundOpt_PlaneWidth-1,d2

.cell:
		move.w	(a1)+,d0
		add.w	d3,d0
		move.w	d0,(a6)
		dbf	d2,.cell
		rts
; End of function SoundOptions_DrawRow

; ---------------------------------------------------------------------------
; Rows are one blank line apart. The tile block is centered on the
; 28-line plane: top margin is (28 - block) / 2, spare line on the
; bottom. Glyph ink does not fill the tile, so that placement left the
; ink 4px high (measured y 41–174: 41px above, 49px below). One more
; tile row would swap those margins. SoundOptions_BiasScroll moves
; plane A down 4px so the ink margins meet. A new row recenters the
; tile block because the start line comes from SoundOpt_Rows. Every
; stamp and the highlight read this table. There is no cursor sprite.
SoundOptions_BiasScroll:
		move.w	#256-4,(V_scroll_value_FG).w	; 32-tile plane, content down 4px
		clr.w	(V_scroll_value_BG).w
		rts
SoundOpt_PlaneLines = 28
SoundOpt_LinePitch = 2
SoundOpt_BlockLines = SoundOpt_LinePitch*(SoundOpt_Rows-1)+1
	if SoundOpt_BlockLines>SoundOpt_PlaneLines
		fatal "Game Options rows do not fit the plane"
	endif
SoundOpt_FirstLine = (SoundOpt_PlaneLines-SoundOpt_BlockLines)/2
SoundOptions_Lines:
ol set SoundOpt_FirstLine
	rept SoundOpt_Rows
		dc.b ol
ol set ol+SoundOpt_LinePitch
	endm
	if (*-SoundOptions_Lines)<>SoundOpt_Rows
		fatal "SoundOptions_Lines count"
	endif
		even
; Row labels, one per SoundOpt_* index. Index 0 is a placeholder: the
; music line is drawn by StampLevelName. Every other row is centered by
; PlaceRow from the string here. A new row needs a levselstr at the same
; index as its SoundOptions_Lines byte, then a PlaceRow with its value length.
SoundOptions_Text:
		levselstr " "
		levselstr "MUSIC VERSION:"
		levselstr "DRUM KIT:"
		levselstr "ENABLE FM6:"
		levselstr "Z80 NO ATTACK:"
		levselstr "DELAY FIRST FRAME:"
    if SMPS_Z80DACInterrupts
		levselstr "Z80 DAC INTERRUPTS:"
    endif
		levselstr "COMP TITLE CARD:"
		levselstr "SOUND TEST"
		levselstr "BACK"

SoundOptions_MusicPrefix:	levselstr "MUSIC TRACK: "

; 2P-only titles (not in LevelSelectText). Campaign uses LevelSelectText.
Name_ALZ:	levselstr "AZURE LAKE"
Name_BPZ:	levselstr "BALLOON PARK"
Name_CGZ:	levselstr "CHROME GADGET"
Name_DPZ:	levselstr "DESERT PALACE"
Name_EMZ:	levselstr "ENDLESS MINE"
Name_LRZ2HP:	levselstr "LAVA REEF 2 * HPZ"

	save
	codepage LEVELSELECT
; Uppercase only — LEVELSELECT has no lowercase (old "Default" flickered).
SoundOptions_DefaultName:
		dc.b	"DEFAULT"
SoundOptions_FlintName:
		dc.b	"Flintstones"
SoundOptions_YdzName:
		dc.b	"Meta YDZ"
SoundOptions_Boss1Name:
		dc.b	"S3D Boss 1"
SoundOptions_Boss2Name:
		dc.b	"S3D Boss 2"
SoundOptions_UnusedName:
		dc.b	"S4 EP1"
SoundOptions_CreditsName:
		dc.b	"CREDITS"
SoundOptions_EndingName:
		dc.b	"ENDING"
SoundOptions_S3Name:
		dc.b	"S3"
SoundOptions_S3DName:
		dc.b	"S3D"
DrumKit_Names:
		dc.b "S3K"
		dc.b "S2 "
		dc.b "S1P"
		dc.b "S2P"
		dc.b "HQ2"
	if (*-DrumKit_Names)<>(DACKit__Last+1)*3
		fatal "DrumKit_Names size"
	endif
OnOff_Names:
		dc.b "OFF"
		dc.b "ON "
SoundOpt_Star:
		dc.b "*"
	restore
	even

SoundOptions_NoVersion:
		dc.b	0
		even

SoundOptions_TwopNamePtrs:
		dc.l	Name_ALZ, Name_BPZ, Name_CGZ, Name_DPZ, Name_EMZ

Jingle_Name_1UP:	levselstr "1UP"
Jingle_Name_Clear:	levselstr "ACT CLEAR"
Jingle_Name_Emerald:	levselstr "CHAOS EMERALD"
Jingle_Name_Cont:	levselstr "CONTINUE"
Jingle_Name_Drown:	levselstr "DROWNING"
Jingle_Name_GameOver:	levselstr "GAME OVER"
Jingle_Name_Invinc:	levselstr "INVINCIBILITY"
Jingle_Name_Knux:	levselstr "KNUCKLES"
Jingle_Name_Title:	levselstr "TITLE SCREEN"
Slot_Name_Sphere:	levselstr "SPECIAL STAGE"
Slot_Name_Boss:		levselstr "BOSS"
Slot_Name_Comp:		levselstr "COMPETITION MENU"
Slot_Name_Credits:	levselstr "CREDITS"
Slot_Name_Data:		levselstr "DATA SELECT"
Slot_Name_Ending:	levselstr "ENDING"
Slot_Name_Final:	levselstr "FINAL BOSS"
Slot_Name_Mini:		levselstr "MINI BOSS"
		even
; Block 1 alphabetical, then block 2 in that same order. Special Stage
; keeps Blue Sphere's place. Main Menu is not a row: it was the same song
; as Data Select. No hyphen: the font has none.
SoundOptions_ExtraNames:
		dc.l	Jingle_Name_1UP, Jingle_Name_Clear, Jingle_Name_Emerald
		dc.l	Jingle_Name_Cont, Jingle_Name_Drown, Jingle_Name_GameOver
		dc.l	Jingle_Name_Invinc, Jingle_Name_Knux, Jingle_Name_Title
		dc.l	Slot_Name_Sphere, Slot_Name_Boss, Slot_Name_Comp
		dc.l	Slot_Name_Credits, Slot_Name_Data, Slot_Name_Ending
		dc.l	Slot_Name_Final, Slot_Name_Mini
	if (*-SoundOptions_ExtraNames)/4<>PickerExtra
		fatal "SoundOptions_ExtraNames size"
	endif
SoundOptions_ExtraMusic:
		dc.b	mus_ExtraLife, mus_GotThroughAct, mus_Emerald
		dc.b	mus_Continue, mus_Drowning, mus_GameOver
		dc.b	mus_Invincibility, mus_Knuckles, mus_TitleScreen
		dc.b	mus_SpecialStage, mus_EndBoss, mus_CompetitionMenu
		dc.b	mus_CreditsK, mus_DataSelect, mus_Ending
		dc.b	mus_FinalBoss, mus_MinibossK
	if (*-SoundOptions_ExtraMusic)<>PickerExtra
		fatal "SoundOptions_ExtraMusic size"
	endif
		even
; Version byte, or the zero byte when the row stays Default.
SoundOptions_ExtraPtr:
		dc.l	Jingle_Ver_Table, SoundOptions_NoVersion, SoundOptions_NoVersion
		dc.l	S3_Continue, SoundOptions_NoVersion, SoundOptions_NoVersion
		dc.l	S3_Invinc, S3_Knuckles, S3_Title
		dc.l	S3D_Special, S3D_BossMain, S3D_Menu
		dc.l	S3D_Credits, S3D_Menu, S3D_Ending
		dc.l	S3D_Final, S3D_BossMini
	if (*-SoundOptions_ExtraPtr)/4<>PickerExtra
		fatal "SoundOptions_ExtraPtr size"
	endif
; $FF = Default only. Otherwise the StampVersion mode.
SoundOptions_ExtraMode:
		dc.b	8, $FF, $FF, 8, $FF, $FF, 10, 8, 8
		dc.b	12, 2, 6, 10, 6, 10, 3, 7
SoundOptions_ExtraMax:
		dc.b	1, 0, 0, 1, 0, 0, 2, 1, 1
		dc.b	1, 3, 1, 2, 1, 2, 1, 4
	if (SoundOptions_ExtraMax-SoundOptions_ExtraMode)<>PickerExtra
		fatal "SoundOptions_ExtraMode size"
	endif
	if (*-SoundOptions_ExtraMax)<>PickerExtra
		fatal "SoundOptions_ExtraMax size"
	endif
		even
SoundOptions_ExtraKit:
		dc.l	Jingle_Kit_Table+0, Jingle_Kit_Table+1, Jingle_Kit_Table+2
		dc.l	Slot_Kit_Table+0, Jingle_Kit_Table+3, Jingle_Kit_Table+4
		dc.l	Jingle_Kit_Table+5, Slot_Kit_Table+1, Slot_Kit_Table+2
		dc.l	Slot_Kit_Table+3, Slot_Kit_Table+4, Slot_Kit_Table+5
		dc.l	Slot_Kit_Table+6, Slot_Kit_Table+7, Slot_Kit_Table+8
		dc.l	Slot_Kit_Table+9, Slot_Kit_Table+11
	if (*-SoundOptions_ExtraKit)/4<>PickerExtra
		fatal "SoundOptions_ExtraKit size"
	endif
S3D_Name_GG1:	levselstr "GREEN GROVE 1"
S3D_Name_GG2:	levselstr "GREEN GROVE 2"
S3D_Name_RR1:	levselstr "RUSTY RUIN 1"
S3D_Name_RR2:	levselstr "RUSTY RUIN 2"
S3D_Name_VV1:	levselstr "VOLCANO VALLEY 1"
S3D_Name_VV2:	levselstr "VOLCANO VALLEY 2"
S3D_Name_SS1:	levselstr "SPRING STADIUM 1"
S3D_Name_SS2:	levselstr "SPRING STADIUM 2"
S3D_Name_DD1:	levselstr "DIAMOND DUST 1"
S3D_Name_DD2:	levselstr "DIAMOND DUST 2"
S3D_Name_GN1:	levselstr "GENE GADGET 1"
S3D_Name_GN2:	levselstr "GENE GADGET 2"
S3D_Name_PP1:	levselstr "PANIC PUPPET 1"
S3D_Name_PP2:	levselstr "PANIC PUPPET 2"
SoundOptions_S3DNames:
		; Genesis order, not alphabetical. Volcano Valley follows Diamond Dust.
		dc.l	S3D_Name_GG1, S3D_Name_GG2, S3D_Name_RR1, S3D_Name_RR2
		dc.l	S3D_Name_SS1, S3D_Name_SS2, S3D_Name_DD1, S3D_Name_DD2
		dc.l	S3D_Name_VV1, S3D_Name_VV2, S3D_Name_GN1, S3D_Name_GN2
		dc.l	S3D_Name_PP1, S3D_Name_PP2
; Index into LevelSelectText for each campaign picker entry (FBZ after MHZ).
; $FF = Name_LRZ2HP (merged Lava Reef 2 * Hidden Palace).
SoundOptions_LevSelZone:
		dc.b	0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,$FF,11,12,12,13
; Act tile to append (0 = none). $11/$12 = LEVELSELECT '1'/'2'.
SoundOptions_LevSelAct:
		dc.b	$11,$12,$11,$12,$11,$12,$11,$12,$11,$12,$11,$12
		dc.b	$11,$12,$11,$12,$11,$12,$11,0,0,$11,$12,0
; Zone ids follow the on-screen list.
; 0–12 campaign (SSZ=10, DEZ=11, DDZ=12), 13–17 = 2P one-act,
; 18–34 = one zone per jingle/slot row, 35–41 = S3D act pairs.
SoundOptions_LevelZones:
		dc.b	0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,11,11,12
		dc.b	13,14,15,16,17
		dc.b	18,19,20,21,22,23,24,25,26
		dc.b	27,28,29,30,31,32,33,34
		dc.b	35,35,36,36,37,37,38,38,39,39,40,40,41,41
	if (*-SoundOptions_LevelZones)<>(GOLevel_Count+PickerExtra+S3D_TrackCount)
		fatal "SoundOptions_LevelZones size"
	endif
; Act bytes: 1/2 for two-act zones (campaign and S3D). 0 for SSZ/DDZ/2P
; and every jingle/slot row, which keep the shared remembered act.
SoundOptions_LevelActs:
		dc.b	1,2,1,2,1,2,1,2,1,2,1,2,1,2,1,2,1,2,1,2,0,1,2,0
		dc.b	0,0,0,0,0
		dc.b	0,0,0,0,0,0,0,0,0
		dc.b	0,0,0,0,0,0,0,0
		dc.b	1,2,1,2,1,2,1,2,1,2,1,2,1,2
	if (*-SoundOptions_LevelActs)<>(GOLevel_Count+PickerExtra+S3D_TrackCount)
		fatal "SoundOptions_LevelActs size"
	endif
SoundOptions_LevelMusic:
		dc.b	mus_AIZ1, mus_AIZ2, mus_HCZ1, mus_HCZ2
		dc.b	mus_MGZ1, mus_MGZ2, mus_CNZ1, mus_CNZ2
		dc.b	mus_ICZ1, mus_ICZ2, mus_LBZ1, mus_LBZ2
		dc.b	mus_MHZ1, mus_MHZ2, mus_FBZ1, mus_FBZ2
		dc.b	mus_SOZ1, mus_SOZ2, mus_LRZ1, mus_LRZ2
		dc.b	mus_SSZ, mus_DEZ1, mus_DEZ2, mus_DDZ
		dc.b	mus_ALZ, mus_BPZ, mus_CGZ, mus_DPZ, mus_EMZ
	; Index 29 is not a picker row. Apply_LevelSongKit uses it when
	; music $3F plays. Cleared RAM is 0, which is the S3K kit.
	if Sonic3_Complete
		dc.b	mus_YellowDesert
	else
		dc.b	$FF
	endif
		even
