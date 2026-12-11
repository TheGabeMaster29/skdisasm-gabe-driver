; Glowing Spheres split-screen demo. The top half is Sonic's view.
; The bottom half is Tails' foreground, in a nametable at VRAM $4000.
; That gap is tiles $200-$27F, between the level art and the sphere art.
; Tiles $400-$47F stay the spheres and bumpers.
;
; A 112px window is half of 224. The normal look puts the player $60 (96px)
; down a 224px screen, which is 16px above the middle. The same ratio on a
; 112px window is $30 (48px). The stage locks the camera's X, so the player
; cannot be recentered sideways.

GlowSplit_NewGame:
		move.w	#$1400,(Current_zone_and_act).w
		move.w	#$1400,(Apparent_zone_and_act).w
		clr.w	(Player_option).w
		rts

; Blank the picture as soon as the title card is finished. The split's
; second plane and sprite list are not ready yet, and a vblank in between
; would show that garbage on the black load screen.
GlowSplit_Hide:
		cmpi.b	#$14,(Current_zone).w
		bne.s	.ret
		move.b	#1,(GlowSplit_hide).w
		move.w	(VDP_reg_1_command).w,d0
		andi.b	#$BF,d0
		move.w	d0,(VDP_reg_1_command).w
		move.w	d0,(VDP_control_port).l
.ret:
		rts

; Turn the split on after the Bonus Stage title card has finished drawing.
; The horizontal interrupt stays off until GlowSplit_Reveal.
GlowSplit_Enable:
		cmpi.b	#$14,(Current_zone).w
		bne.s	.ret
		bsr.s	GlowSplit_Hide
		move.w	#1,(Glowing_split_flag).w
		move.w	#$30,(Distance_from_top).w
		move.w	#$30,(Distance_from_top_P2).w
		lea	(Sprite_table).w,a0
		jsr	(Init_SpriteTable2).l
		jsr	(Init_SpriteTable_2Player).l
		lea	(Sprite_table_alternate).l,a0
		jsr	(Init_SpriteTable2).l
		jsr	(Init_SpriteTable_2Player).l
		lea	(Sprite_table_P2).l,a0
		jsr	(Init_SpriteTable2).l
		lea	(Sprite_table_P2_alternate).l,a0
		jsr	(Init_SpriteTable2).l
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
		lea	(Plane_buffer).w,a0
		lea	(Block_table).w,a2
		lea	(Level_layout_main).w,a3
		move.w	(Camera_Y_pos_rounded).w,d0
		move.w	#$4000,d7
		jsr	(Refresh_PlaneFull).l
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
	if GlowingSpheresInterlace
		jsr	GlowSplit_RepackFrame(pc)
	endif
.ret:
		rts

; Send Tails' finished sprite list to the sprite table. The list is only as
; long as the sprites that were drawn, so the mid-screen upload does not
; stall the 68000 for a whole table.
GlowSplit_DMA_P2:
		move.w	(Object_respawn_table+$280).w,d3
		bne.s	.length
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
		move.l	#(($9600|((((Object_respawn_table)>>1)&$FF00)>>8))<<16)|($9500|(((Object_respawn_table)>>1)&$FF)),(a5)
		move.w	#$9700|(((((Object_respawn_table)>>1)&$FF0000)>>16)&$7F),(a5)
		move.w	#(vdpComm($F800,VRAM,DMA)>>16)&$FFFF,(a5)
		move.w	#vdpComm($F800,VRAM,DMA)&$FFFF,(DMA_trigger_word).w
		move.w	(DMA_trigger_word).w,(a5)
		rts

; Tails touched the bottom zapper. He is gone for this visit to the stage.
; Blank the picture and freeze the stage, then come back as one screen.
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
