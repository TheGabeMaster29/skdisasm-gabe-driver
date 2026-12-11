; Glowing Spheres split-screen demo. The top half is Sonic's view.
; The bottom half is Tails' foreground, in a nametable at VRAM $4000.
; That gap is tiles $200-$27F, between the level art and the sphere art.
; Tiles $400-$47F stay the spheres and bumpers.
;
; A 112px window is half of 224. The normal look puts the player $60 (96px)
; down a 224px screen, which is 16px above the middle. The same ratio on a
; 112px window is $30 (48px). The stage locks the camera's X, so the player
; cannot be recentered sideways.

	if GlowingSpheresSplit
; Co-op demo only. A new game from the data select starts zone $14 as Sonic
; and Tails. Match Race does not call this; it starts from the course list.
GlowSplit_NewGame:
		move.w	#$1400,(Current_zone_and_act).w
		move.w	#$1400,(Apparent_zone_and_act).w
		clr.w	(Player_option).w
	if GlowingSpheresVS
		jsr	GSVS_Boot(pc)
	endif
		rts
	endif

; Open both windows before the title card moves. The card is sprites on a
; black screen, so the second plane is cleared to tile 0 first. That is the
; same black the normal card sits on, and the horizontal interrupt can run
; for the whole card without showing an unfilled map.
GlowSplit_Enable:
		cmpi.b	#$14,(Current_zone).w
		bne.w	.ret
		tst.w	(Glowing_split_flag).w
		bne.w	.ret
		move	sr,-(sp)
		move	#$2700,sr
		move.w	#1,(Glowing_split_flag).w
		move.w	#$30,(Distance_from_top).w
		move.w	#$30,(Distance_from_top_P2).w
		dmaFillVRAM 0,$4000,$1000
		move.w	#$4EF9,(H_int_jump).w
		move.l	#HInt,(H_int_addr).w
		move.w	#$8014,(VDP_control_port).l
		move.w	#$8A70,(H_int_counter_command).w
		move.w	#$8A70,(VDP_control_port).l
		lea	(GlowSplit_P2_Sprites).l,a0
		jsr	(Init_SpriteTable2).l
		clr.w	(GlowSplit_P2_Sprites+$280).l
		move	(sp)+,sr
.ret:
		rts

; Tails' sprite list. The competition tables at $FF7880 sit on the pachinko
; palette cycle (Chunk_table+$7800), which is why both windows lost the same
; background colors. This gap is past the animated art and before that palette.
GlowSplit_P2_Sprites =		$FF6D00

; Screen-fixed sprites (the title card) use a Y that assumes a 224-line
; screen, where 128 is the top. Fold that into the top 112-line window.
; The bottom window is the same value plus 112, which the player 2 pass adds.
GlowSplit_WindowY:
		tst.w	(Glowing_split_flag).w
		beq.s	.ret
		subi.w	#128,d1
		asr.w	#1,d1
		addi.w	#128,d1
.ret:
		rts

; Called from the first level vblank, after the black palette and the
; nametables have been uploaded. Only then is the picture allowed on.
GlowSplit_Reveal:
		tst.b	(GlowSplit_hide).w
		beq.s	.ret
		tst.w	(Glowing_split_flag).w
		beq.s	.ret
		move.w	#$4EF9,(H_int_jump).w
		move.l	#HInt,(H_int_addr).w
		move.w	#$8014,(VDP_control_port).l
		move.w	#$8A70,(H_int_counter_command).w
		move.w	#$8A70,(VDP_control_port).l
		move.w	(VDP_reg_1_command).w,d0
		ori.b	#$40,d0
		move.w	d0,(VDP_reg_1_command).w
		move.w	d0,(VDP_control_port).l
		clr.b	(GlowSplit_hide).w
.ret:
		rts

GlowSplit_MoveCameras:
		tst.w	(Glowing_split_flag).w
		beq.s	.ret
		tst.l	(Player_2).w
		beq.s	.ret
		move.l	(Camera_min_X_pos).w,(Camera_min_X_pos_P2).w
		move.l	(Camera_min_Y_pos).w,(Camera_min_Y_pos_P2).w
		lea	(Player_2).w,a0
		lea	(Camera_X_pos_P2).w,a1
		lea	(Camera_min_X_pos_P2).w,a2
		lea	(H_scroll_amount_P2).w,a4
		lea	(H_scroll_frame_offset_P2).w,a5
		lea	(Stat_table).w,a6
		jsr	(MoveCameraX).l
		lea	(Player_2).w,a0
		lea	(Camera_Y_pos_P2).w,a1
		lea	(Camera_min_X_pos_P2).w,a2
		lea	(V_scroll_amount_P2).w,a4
		move.w	(Distance_from_top_P2).w,d3
		jsr	(MoveCameraY).l
		jsr	GlowSplit_ClampY(pc)
.ret:
		rts

; Pull the camera toward "player Y - $30" by at most 16 pixels.
; One tile row covers that, so the picture does not tear.
; a0 = player, a1 = that player's camera Y, a2 = that player's min-X
; (the Y limits sit four and six bytes past a2).
GlowSplit_ClampY:
		tst.w	(Glowing_split_flag).w
		beq.s	.ret
		move.w	y_pos(a0),d0
		sub.w	(a1),d0
		subi.w	#$30,d0
		beq.s	.ret
		cmpi.w	#$10,d0
		ble.s	.notfar
		move.w	#$10,d0
.notfar:
		cmpi.w	#-$10,d0
		bge.s	.apply
		move.w	#-$10,d0
.apply:
		add.w	d0,(a1)
		move.w	(a1),d0
		cmp.w	4(a2),d0
		bge.s	.minok
		move.w	4(a2),(a1)
.minok:
		move.w	(a1),d0
		cmp.w	6(a2),d0
		ble.s	.ret
		move.w	6(a2),(a1)
.ret:
		rts

; Point the lower lines at Tails and remember his vertical scroll.
GlowSplit_AfterScroll:
		tst.w	(Glowing_split_flag).w
		beq.s	.ret
		move.w	(Camera_Y_pos_P2).w,d0
		subi.w	#112,d0
		move.w	d0,(V_scroll_value_P2).w
		move.w	(Camera_Y_pos_P2).w,d0
		asr.w	#3,d0
		subi.w	#112,d0
		move.w	d0,(V_scroll_value_BG_P2).w
		move.l	(V_scroll_value_P2).w,(V_scroll_value_P2_copy).w
		lea	(H_scroll_buffer+(112*4)).w,a1
		move.w	(Camera_X_pos_P2).w,d0
		neg.w	d0
		moveq	#112-1,d1
.loop:
		move.w	d0,(a1)
		addq.w	#4,a1
		dbf	d1,.loop
.ret:
		rts

; Fill Tails' nametable with the view that was just drawn for Sonic.
GlowSplit_InitPlane:
		tst.w	(Glowing_split_flag).w
		beq.s	.ret
		move.l	(Camera_X_pos).w,(Camera_X_pos_P2).w
		move.l	(Camera_Y_pos).w,(Camera_Y_pos_P2).w
		move.w	(Camera_X_pos).w,(Camera_X_pos_P2_copy).w
		move.w	(Camera_X_pos).w,(Camera_X_pos_P2_rounded).w
		move.w	(Camera_Y_pos).w,(Camera_Y_pos_P2_copy).w
		move.w	(Camera_Y_pos).w,(Camera_Y_pos_P2_rounded).w
		move.w	(Camera_X_pos_BG_copy).w,(Camera_X_pos_P2_BG_copy).w
		move.w	(Camera_X_pos_BG_rounded).w,(Camera_X_pos_P2_BG_rounded).w
		move.w	(Camera_Y_pos_BG_copy).w,(Camera_Y_pos_P2_BG_copy).w
		move.w	(Camera_Y_pos_BG_rounded).w,(Camera_Y_pos_P2_BG_rounded).w
		move.b	#1,(GlowSplit_p2_page).w
.ret:
		rts

; Level setup draws the planes with interrupts off for a few frames. The
; horizontal interrupt cannot swap sprite tables during that, so put both
; windows' sprites in the one table first. Otherwise the top card vanishes.
GlowSplit_HoldSprites:
		tst.w	(Glowing_split_flag).w
		beq.s	.ret
		lea	(Sprite_table).w,a0
		move.l	a0,a2
		moveq	#$50-1,d0
.scan:
		tst.w	(a0)
		beq.s	.next
		movea.l	a0,a2
.next:
		addq.w	#8,a0
		dbf	d0,.scan
		addq.w	#8,a2
		move.l	a2,d0
		subi.l	#Sprite_table,d0
		lsr.w	#3,d0
		moveq	#$50,d1
		sub.w	d0,d1
		subq.w	#1,d1
		bmi.s	.dma
		lea	(GlowSplit_P2_Sprites).l,a1
		movea.l	a2,a0
.loop:
		tst.w	(a1)
		beq.s	.dma
		move.w	(a1)+,(a0)+
		move.b	(a1)+,(a0)+
		addq.w	#1,a0
		addq.w	#1,a1
		move.l	(a1)+,(a0)+
		dbf	d1,.loop
.dma:
		dma68kToVDP Sprite_table,$F800,$280,VRAM
.ret:
		rts

; Draw the next rows of Tails' nametable. Called from vblank.
GlowSplit_ServicePlane:
		tst.b	(GlowSplit_p2_page).w
		beq.s	.ret
		cmpi.b	#17,(GlowSplit_p2_page).w
		bhs.s	.done
		movem.l	d0-d7/a0-a6,-(sp)
		moveq	#4-1,d2
.rows:
		moveq	#0,d0
		move.b	(GlowSplit_p2_page).w,d0
		cmpi.w	#17,d0
		bhs.s	.pop
		subq.w	#1,d0
		lsl.w	#4,d0
		add.w	(Camera_Y_pos_rounded).w,d0
		move.w	(Camera_X_pos).w,d1
		lea	(Plane_buffer).w,a0
		lea	(Block_table).w,a2
		lea	(Level_layout_main).w,a3
		move.w	#$4000,d7
		moveq	#$20,d6
		move.w	d2,-(sp)
		jsr	(Setup_TileRowDraw).l
		jsr	(VInt_DrawLevel).l
		move.w	(sp)+,d2
		addq.b	#1,(GlowSplit_p2_page).w
		dbf	d2,.rows
.pop:
		movem.l	(sp)+,d0-d7/a0-a6
		cmpi.b	#17,(GlowSplit_p2_page).w
		blo.s	.ret
.done:
		clr.b	(GlowSplit_p2_page).w
.ret:
		rts

; Draw Tails' new rows after Sonic's rows, into the same plane buffer.
GlowSplit_UploadP2:
		tst.w	(Glowing_split_flag).w
		beq.w	.ret
		lea	(Plane_buffer).w,a0
		lea	(Plane_buffer+$480).w,a1
.scan:
		cmpa.l	a1,a0
		bhs.s	.ret
		tst.w	(a0)
		beq.s	.draw
		move.w	2(a0),d0
		andi.w	#$7FFF,d0
		addq.w	#1,d0
		lsl.w	#3,d0
		addq.w	#4,a0
		adda.w	d0,a0
		bra.s	.scan
.draw:
		move.l	a1,d0
		sub.l	a0,d0
		cmpi.l	#$160,d0
		blo.s	.ret
		lea	(Block_table).w,a2
		lea	(Level_layout_main).w,a3
		move.w	#$4000,d7
		move.w	(Camera_X_pos_P2).w,(Camera_X_pos_P2_copy).w
		move.w	(Camera_Y_pos_P2).w,(Camera_Y_pos_P2_copy).w
		lea	(Camera_X_pos_P2_copy).w,a6
		lea	(Camera_X_pos_P2_rounded).w,a5
		move.w	(Camera_Y_pos_P2_copy).w,d1
		moveq	#$F,d6
		jsr	(Draw_TileColumn).l
		lea	(Block_table).w,a2
		lea	(Level_layout_main).w,a3
		move.w	#$4000,d7
		lea	(Camera_Y_pos_P2_copy).w,a6
		lea	(Camera_Y_pos_P2_rounded).w,a5
		move.w	(Camera_X_pos_P2_copy).w,d1
		moveq	#$15,d6
		jsr	(Draw_TileRow).l
		; bsr.s	GlowSplit_DrawP2BG
	if GlowingSpheresInterlace
		jsr	GlowSplit_RepackFrame(pc)
	endif
.ret:
		rts

; Plane B is shared, and only Sonic's background scroll was being redrawn.
; Rows Tails can see stayed at tile 0, which is the black square.
GlowSplit_DrawP2BG:
		move.l	a1,d0
		sub.l	a0,d0
		cmpi.l	#$160,d0
		blo.s	.ret
		move.w	(Camera_Y_pos_P2).w,d0
		asr.w	#3,d0
		move.w	d0,(Camera_Y_pos_P2_BG_copy).w
		move.w	(Camera_X_pos_BG_copy).w,(Camera_X_pos_P2_BG_copy).w
		move.w	(Camera_X_pos_BG_copy).w,-(sp)
		move.w	(Camera_X_pos_BG_rounded).w,-(sp)
		move.l	(Camera_Y_pos_BG_copy).w,-(sp)
		move.w	(Camera_Y_pos_BG_rounded).w,-(sp)
		move.w	(Camera_X_pos_P2_BG_copy).w,(Camera_X_pos_BG_copy).w
		move.w	(Camera_X_pos_P2_BG_rounded).w,(Camera_X_pos_BG_rounded).w
		move.w	(Camera_Y_pos_P2_BG_copy).w,(Camera_Y_pos_BG_copy).w
		move.w	(Camera_Y_pos_P2_BG_rounded).w,(Camera_Y_pos_BG_rounded).w
		lea	(Block_table).w,a2
		lea	(Level_layout_main+2).w,a3
		move.w	#VRAM_Plane_B_Name_Table,d7
		jsr	(DrawBGAsYouMove).l
		move.w	(Camera_X_pos_BG_rounded).w,(Camera_X_pos_P2_BG_rounded).w
		move.w	(Camera_Y_pos_BG_rounded).w,(Camera_Y_pos_P2_BG_rounded).w
		move.w	(sp)+,(Camera_Y_pos_BG_rounded).w
		move.l	(sp)+,(Camera_Y_pos_BG_copy).w
		move.w	(sp)+,(Camera_X_pos_BG_rounded).w
		move.w	(sp)+,(Camera_X_pos_BG_copy).w
.ret:
		rts

; Upload Tails' sprite list. The renderer masks interrupts until the list
; is finished, and the length is capped at the sprite table so the transfer
; cannot run into the life-icon tiles that follow it.
GlowSplit_DMA_P2:
		movem.l	d1/d3/a0,-(sp)
		lea	(GlowSplit_P2_Sprites).l,a0
		move.w	(GlowSplit_P2_Sprites+$280).l,d3
		beq.s	.fulllen
		cmpi.w	#$280,d3
		bls.s	.length
.fulllen:
		move.w	#$280,d3
.length:
		lsr.w	#1,d3
		lea	(VDP_control_port).l,a5
		move.w	#$9300,d0
		move.b	d3,d0
		move.w	d0,(a5)
		move.w	#$9400,d0
		lsr.w	#8,d3
		move.b	d3,d0
		move.w	d0,(a5)
		move.l	a0,d0
		lsr.l	#1,d0
		move.w	#$9500,d1
		move.b	d0,d1
		move.w	d1,(a5)
		lsr.l	#8,d0
		move.w	#$9600,d1
		move.b	d0,d1
		move.w	d1,(a5)
		lsr.l	#8,d0
		andi.b	#$7F,d0
		move.w	#$9700,d1
		move.b	d0,d1
		move.w	d1,(a5)
		move.w	#(vdpComm($F800,VRAM,DMA)>>16)&$FFFF,(a5)
		move.w	#vdpComm($F800,VRAM,DMA)&$FFFF,(DMA_trigger_word).w
		move.w	(DMA_trigger_word).w,(a5)
		movem.l	(sp)+,d1/d3/a0
		rts

	if GlowingSpheresSplit
; Co-op demo only. Tails touched the zapper, so he is removed and the split ends.
; Match Race never calls this.
GlowSplit_TailsZapped:
		clr.l	(Player_2).w
		clr.b	(Player_2+object_control).w
		clr.l	(Tails_tails).w

GlowSplit_BeginHold:
		tst.b	(GlowSplit_hold).w
		bne.s	.ret
		st	(GlowSplit_hold).w
		move.b	#8,(GlowSplit_blank).w
		move.b	#1,(Ctrl_1_locked).w
		move.b	#1,(Ctrl_2_locked).w
		clr.w	(Ctrl_1_logical).w
		clr.w	(Ctrl_2_logical).w
		clr.w	(Glowing_split_flag).w
		move.w	#$60,(Distance_from_top).w
		move.w	(VDP_reg_1_command).w,d0
		andi.b	#$BF,d0
		move.w	d0,(VDP_reg_1_command).w
		move.w	d0,(VDP_control_port).l
		move.w	#$8230,(VDP_control_port).l
		move.w	#$8004,(VDP_control_port).l
		move.w	#$8AFF,(H_int_counter_command).w
		move.w	#$8AFF,(VDP_control_port).l
.ret:
		rts
	endif

; One vblank of the frozen blank. Objects, input, and the level timer
; are not run by the caller while GlowSplit_hold is set.
GlowSplit_ServiceHold:
		move.b	#VInt_ID_8,(V_int_routine).w
		jsr	(Wait_VSync).l
		jsr	(PlainDeformation).l
		subq.b	#1,(GlowSplit_blank).w
		bne.s	.ret
		jsr	(Render_Sprites).l
		move.b	#VInt_ID_8,(V_int_routine).w
		jsr	(Wait_VSync).l
		move.w	(VDP_reg_1_command).w,d0
		ori.b	#$40,d0
		move.w	d0,(VDP_reg_1_command).w
		move.w	d0,(VDP_control_port).l
		clr.b	(GlowSplit_hold).w
		clr.b	(Ctrl_1_locked).w
		clr.b	(Ctrl_2_locked).w
.ret:
		rts

	if GlowingSpheresVS

; Match race. The visible clock is Timer, counting down from 2:00.
; Lap time is not shown. Only banked rings score when it reaches 0:00.

GSVS_Boot:
		move.b	#1,(GS_VS_active).w
		clr.b	(GS_VS_phase).w
		clr.b	(GS_VS_armed).w
		clr.w	(GS_VS_hold).w
		clr.w	(GS_VS_unbanked).w
		clr.w	(GS_VS_banked).w
		clr.w	(GS_VS_unbanked_p2).w
		clr.w	(GS_VS_banked_p2).w
		clr.w	(GS_VS_start_x).w
		clr.w	(GS_VS_start_y).w
		clr.b	(Competition_items).w		; Enabled: +10, -10, bumper
		rts

; Level load clears object RAM, which is where these words live, so the
; match is armed again after that clear. Items are left as the menu set them.
GSVS_Rearm:
		move.b	#1,(GS_VS_active).w
		clr.b	(GS_VS_phase).w
		clr.b	(GS_VS_armed).w
		clr.w	(GS_VS_hold).w
		clr.w	(GS_VS_unbanked).w
		clr.w	(GS_VS_banked).w
		clr.w	(GS_VS_unbanked_p2).w
		clr.w	(GS_VS_banked_p2).w
		clr.w	(GS_VS_start_x).w
		clr.w	(GS_VS_start_y).w
		rts

GSVS_Arm:
		tst.b	(GS_VS_active).w
		beq.s	.ret
		tst.b	(GS_VS_armed).w
		bne.s	.pads
		jsr	GSVS_Slash(pc)
		move.b	#2,(Timer_minute).w
		clr.b	(Timer_second).w
		clr.b	(Timer_frame).w
		move.b	#1,(GS_VS_armed).w
		move.b	#1,(Update_HUD_timer).w
		move.w	(Player_1+x_pos).w,(GS_VS_start_x).w
		move.w	(Player_1+y_pos).w,(GS_VS_start_y).w
		move.w	#$7FFF,(Tails_CPU_idle_timer).w
.pads:
		cmpi.w	#$400,(Player_1+y_pos).w
		blo.s	.p2y
		bclr	#6,(Player_1+$2E).w
.p2y:
		cmpi.w	#$400,(Player_2+y_pos).w
		blo.s	.rety
		bclr	#6,(Player_2+$2E).w
.rety:
		rts
.ret:
		rts

; Called instead of the stock timer increment. a6 is the VDP data port.
GSVS_Tick:
		tst.b	(GS_VS_active).w
		beq.w	.no
		tst.b	(GS_VS_phase).w
		bne.w	.banner
		tst.b	(Update_HUD_timer).w
		beq.w	.no
		jsr	GSVS_Arm(pc)
		tst.b	(GS_VS_armed).w
		beq.w	.draw
		tst.l	(Timer).w
		bne.s	.dec
		; Something (the title card) wiped the clock. Put 2:00 back.
		move.b	#2,(Timer_minute).w
		clr.b	(Timer_second).w
		clr.b	(Timer_frame).w
		bra.w	.draw
.dec:
		subq.b	#1,(Timer_frame).w
		bcc.w	.draw
		move.b	#59,(Timer_frame).w
		subq.b	#1,(Timer_second).w
		bcc.w	.draw
		move.b	#59,(Timer_second).w
		subq.b	#1,(Timer_minute).w
		bcc.w	.draw
		clr.b	(Timer_minute).w
		clr.b	(Timer_second).w
		clr.b	(Timer_frame).w
		jsr	GSVS_Horn(pc)
		bra.s	.draw
.banner:
		subq.w	#1,(GS_VS_hold).w
		bhi.s	.draw
		clr.b	(GS_VS_active).w
		clr.w	(Glowing_split_flag).w
		move.b	#GameMode_CompetitionLevelSelect,(Game_mode).w
		rts
.draw:
		move.l	#vdpComm(tiles_to_bytes(ArtTile_Ring+$36),VRAM,WRITE),d0
		moveq	#0,d1
		move.b	(Timer_minute).w,d1
		jsr	(DrawSingleDigitNumber).l
		move.l	#vdpComm(tiles_to_bytes(ArtTile_Ring+$3A),VRAM,WRITE),d0
		moveq	#0,d1
		move.b	(Timer_second).w,d1
		jsr	(DrawTwoDigitNumber).l
		move.l	#vdpComm(tiles_to_bytes(ArtTile_Ring+$3E),VRAM,WRITE),d0
		moveq	#0,d1
		move.w	(GS_VS_unbanked).w,d1
		jsr	GSVS_Draw3(pc)
		move.l	#vdpComm(tiles_to_bytes(ArtTile_Ring+$46),VRAM,WRITE),d0
		moveq	#0,d1
		move.w	(GS_VS_banked).w,d1
		jsr	GSVS_Draw3(pc)
		move.l	#vdpComm(tiles_to_bytes(ArtTile_Ring+$A0),VRAM,WRITE),d0
		moveq	#0,d1
		move.w	(GS_VS_unbanked_p2).w,d1
		jsr	GSVS_Draw3(pc)
		move.l	#vdpComm(tiles_to_bytes(ArtTile_Ring+$A8),VRAM,WRITE),d0
		moveq	#0,d1
		move.w	(GS_VS_banked_p2).w,d1
		jsr	GSVS_Draw3(pc)
		moveq	#1,d0
		rts
.no:
		moveq	#0,d0
		rts

GSVS_Horn:
		move.b	#1,(GS_VS_phase).w
		move.w	#$78,(GS_VS_hold).w
		move.b	#1,(Ctrl_1_locked).w
		move.b	#1,(Ctrl_2_locked).w
		clr.w	(Ctrl_1_logical).w
		clr.w	(Ctrl_2_logical).w
		clr.b	(Update_HUD_timer).w
		moveq	#signextendB(sfx_Goal),d0
		jsr	(Play_SFX).l
		jsr	GSVS_BannerArt(pc)
		rts

GSVS_BannerArt:
		lea	(ArtKos_CompetitionResults).l,a0
		lea	(Kos_decomp_buffer).l,a1
		jsr	(Kos_Decomp).l
		lea	(Kos_decomp_buffer+$83*32).l,a0
		move.l	#vdpComm(tiles_to_bytes(ArtTile_Ring+$90),VRAM,WRITE),(VDP_control_port).l
		lea	(VDP_data_port).l,a1
		move.w	#(16*8)-1,d0
.copy:
		move.l	(a0)+,(a1)
		dbf	d0,.copy
		rts

; a2 = player. +10 onto that player's open loop.
GSVS_Add10:
		cmpa.w	#Player_2,a2
		beq.s	.p2
		addi.w	#10,(GS_VS_unbanked).w
		rts
.p2:
		addi.w	#10,(GS_VS_unbanked_p2).w
		rts

; a2 = player. Take 10, open loop first, then the bank, never below 0.
GSVS_Pen10:
		cmpa.w	#Player_2,a2
		beq.s	.p2
		lea	(GS_VS_unbanked).w,a3
		lea	(GS_VS_banked).w,a4
		bra.s	.do
.p2:
		lea	(GS_VS_unbanked_p2).w,a3
		lea	(GS_VS_banked_p2).w,a4
.do:
		move.w	(a3),d0
		subi.w	#10,d0
		bpl.s	.keep
		add.w	d0,(a4)
		bpl.s	.zero
		clr.w	(a4)
.zero:
		clr.w	(a3)
		bra.s	.sfx
.keep:
		move.w	d0,(a3)
.sfx:
		moveq	#signextendB(sfx_SpikeHit),d0
		jsr	(Play_SFX).l
		rts

; a1 = player who reached the top.
GSVS_Bank:
		cmpa.w	#Player_2,a1
		beq.s	.p2
		move.w	(GS_VS_unbanked).w,d0
		add.w	d0,(GS_VS_banked).w
		clr.w	(GS_VS_unbanked).w
		bra.s	.move
.p2:
		move.w	(GS_VS_unbanked_p2).w,d0
		add.w	d0,(GS_VS_banked_p2).w
		clr.w	(GS_VS_unbanked_p2).w
.move:
		move.w	(GS_VS_start_x).w,x_pos(a1)
		move.w	(GS_VS_start_y).w,y_pos(a1)
		clr.l	x_vel(a1)
		clr.w	y_vel(a1)
		clr.w	ground_vel(a1)
		clr.b	object_control(a1)
		bclr	#6,$2E(a1)
		jsr	GSVS_ClearRespawn(pc)
		rts

; a0 = this player's zapper, a1 = player. After the 60-frame campaign hold.
GSVS_ResetPlayer:
		clr.b	object_control(a1)
		bclr	#7,$2E(a1)
		move.w	(GS_VS_start_x).w,x_pos(a1)
		move.w	(GS_VS_start_y).w,y_pos(a1)
		clr.l	x_vel(a1)
		clr.w	y_vel(a1)
		clr.w	ground_vel(a1)
		cmpa.w	#Player_2,a1
		beq.s	.p2
		clr.w	(GS_VS_unbanked).w
		bra.s	.line
.p2:
		clr.w	(GS_VS_unbanked_p2).w
.line:
		move.w	#$F30,y_pos(a0)
		move.b	#4*60,$25(a0)
		clr.b	subtype(a0)
		clr.b	$24(a0)
		jsr	GSVS_ClearRespawn(pc)
		rts

; a0 = prize. Items Disabled: every sphere is +10. Enabled: +10, bumper, or -10.
GSVS_FilterPrize:
		tst.b	(GS_VS_active).w
		beq.s	.ret
		tst.b	(Competition_items).w
		beq.s	.on
		move.b	#3,subtype(a0)
		rts
.on:
		move.b	subtype(a0),d0
		cmpi.b	#5,d0
		beq.s	.ret
		cmpi.b	#3,d0
		beq.s	.ret
		cmpi.b	#1,d0
		beq.s	.bad
		cmpi.b	#6,d0
		blo.s	.bump
		cmpi.b	#8,d0
		bhi.s	.bump
.bad:
		move.b	#$A,subtype(a0)
		rts
.bump:
		move.b	#5,subtype(a0)
.ret:
		rts

; Red copy of the ring's golds, on palette line 2, reapplied after the cycle.
GSVS_RedRing:
		tst.b	(GS_VS_active).w
		beq.s	.ret
		lea	(Normal_palette_line_3+7*2).w,a0
		lea	(Target_palette_line_3+7*2).w,a1
		move.w	#$00E,(a0)+
		move.w	#$00E,(a1)+
		move.w	#$008,(a0)+
		move.w	#$008,(a1)+
		move.w	#$004,(a0)+
		move.w	#$004,(a1)+
.ret:
		rts

GSVS_WordMap:
		dc.w 4
		dc.b  $F8,   0,   0,   0, $FF, $F0
		dc.b  $F8,   0,   0,   1, $FF, $F8
		dc.b  $F8,   0,   0,   2,   0,   0
		dc.b  $F8,   0,   0,   3,   0,   8
		even
; Blank course plate. The name is a later task (title card or Competition
; menu font, "BONUS 2"). This is the same banner, slant, and bar as the
; other rows, with the letter area left empty.
GSVS_BonusPlate:
		dc.w $A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A444,$A444,$A444,$A444,$A444
		dc.w $A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A44F
		dc.w $A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A44F,$A2AB
		dc.w $A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A2FB,$A44F,$A2AB,$A2AB
		dc.w $A460,$A460,$A460,$A460,$A460,$A460,$A460,$A460,$A460,$A460,$A460,$A461,$A2AB,$A2AB,$A2AB

GSVS_RingMap:
		dc.w 1
		dc.b  $F8,   5,   0,   0, $FF, $F8
		even

; Player 2's collected-state tables sit in the unused tail of the layout buffer.
GS_VS_respawn_p2 =			Level_layout_header+$A00

GSVS_ClearRespawn:
		lea	(Object_respawn_table_2).w,a3
		cmpa.w	#Player_2,a1
		bne.s	.table
		lea	(GS_VS_respawn_p2).w,a3
.table:
		move.w	#$200-1,d0
.clr:
		bclr	#7,(a3)+
		dbf	d0,.clr
		rts

; Draw three digits, including zeros. d0 = VDP command, d1 = value, a6 = data port.
GSVS_Draw3:
		movem.l	d2-d3/a1/a3,-(sp)
		lea	(ArtUnc_HUDDigits).l,a1
		move.l	#100,d3
		bsr.s	.one
		move.l	#10,d3
		bsr.s	.one
		moveq	#1,d3
		bsr.s	.one
		movem.l	(sp)+,d2-d3/a1/a3
		rts
.one:
		moveq	#0,d2
.sub:
		sub.l	d3,d1
		bcs.s	.put
		addq.w	#1,d2
		bra.s	.sub
.put:
		add.l	d3,d1
		lsl.w	#6,d2
		move.l	d0,VDP_control_port-VDP_data_port(a6)
		lea	(a1,d2.w),a3
	rept 16
		move.l	(a3)+,(a6)
	endm
		addi.l	#$40<<16,d0
		rts

; One shared slash tile between the two ring numbers.
GSVS_Slash:
		move.l	#vdpComm(tiles_to_bytes(ArtTile_Ring+$44),VRAM,WRITE),(VDP_control_port).l
		lea	(VDP_data_port).l,a1
		lea	(GSVS_SlashArt).l,a0
		moveq	#16-1,d0
.pix:
		move.l	(a0)+,(a1)
		dbf	d0,.pix
		rts

GSVS_SlashArt:
		dc.l $0000000E,$000000E0,$00000E00,$0000E000
		dc.l $000E0000,$00E00000,$0E000000,$E0000000
		dc.l $0000000E,$000000E0,$00000E00,$0000E000
		dc.l $000E0000,$00E00000,$0E000000,$E0000000

; Top window. Time, then RINGS unbanked / banked, then the life icon.
GSVS_HudP1:
		dc.w 9
		dc.b $80, $D,$20,$10,  0,  0
		dc.b $80, $D,$20,$28,  0,$28
		dc.b $90, $D,$20,  8,  0,  0
		dc.b $90,  1,$20,  0,  0,$20
		dc.b $90,  9,$20,$30,  0,$30
		dc.b $90,  1,$20,$36,  0,$48
		dc.b $90,  9,$20,$38,  0,$50
		dc.b $40,  5,  1, $A,  0,  0
		dc.b $40, $D,$21, $E,  0,$10
		even

; Bottom window. Same labels and clock. Ring numbers are this player's tiles.
GSVS_HudP2:
		dc.w 9
		dc.b $80, $D,$20,$10,  0,  0
		dc.b $80, $D,$20,$28,  0,$28
		dc.b $90, $D,$20,  8,  0,  0
		dc.b $90,  1,$20,  0,  0,$20
		dc.b $90,  9,$20,$92,  0,$30
		dc.b $90,  1,$20,$36,  0,$48
		dc.b $90,  9,$20,$9A,  0,$50
		dc.b $40,  5,  1, $A,  0,  0
		dc.b $40, $D,$21, $E,  0,$10
		even

; a0 = layout entry (Y word), a3 = this object's respawn byte. Spawns the
; player 2 copy of a pickup when that player's collected bit is still clear.
GSVS_TwinLayout:
		movem.l	d0-d2/a1-a2/a4,-(sp)
		tst.b	(GS_VS_active).w
		beq.w	.out
		cmpi.b	#$14,(Current_zone).w
		bne.w	.out
		move.b	2(a0),d2
		cmpi.b	#235,d2
		blo.w	.out
		cmpi.b	#237,d2
		bhi.w	.out
		move.w	a3,d1
		subi.w	#Object_respawn_table_2,d1
		bmi.w	.out
		cmpi.w	#$200,d1
		bhs.w	.out
		addi.w	#GS_VS_respawn_p2,d1
		movea.w	d1,a2
		bset	#7,(a2)
		bne.w	.out
		jsr	(AllocateObject).l
		bne.s	.give
		move.w	-2(a0),x_pos(a1)
		move.w	(a0),d1
		move.w	d1,d2
		andi.w	#$FFF,d1
		move.w	d1,y_pos(a1)
		rol.w	#3,d2
		andi.w	#3,d2
		move.b	d2,render_flags(a1)
		move.b	d2,status(a1)
		move.b	#1,$2C(a1)
		move.b	3(a0),subtype(a1)
		move.w	a2,respawn_addr(a1)
		move.b	2(a0),d2
		movea.l	(Object_index_addr).w,a4
		add.w	d2,d2
		add.w	d2,d2
		move.l	(a4,d2.w),(a1)
		bra.s	.out
.give:
		bclr	#7,(a2)
.out:
		movem.l	(sp)+,d0-d2/a1-a2/a4
		rts

	endif

	if GlowingSpheresInterlace
; One 8x8 stamp becomes one 8x16 cell: even lines are the original rows,
; odd lines repeat them. This is the mechanical conversion. It does not
; resample, and the level's block map still addresses 8x8 cells.
GlowSplit_RepackFrame:
		lea	(Plane_buffer).w,a0
		lea	(Plane_buffer+$200).w,a1
		moveq	#8-1,d0
.row:
		move.l	(a0)+,d1
		move.l	d1,(a1)+
		move.l	d1,(a1)+
		dbf	d0,.row
		rts
	endif
