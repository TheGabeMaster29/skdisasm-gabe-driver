; Glowing Spheres split-screen demo. The top half is Sonic's view.
; The bottom half is Tails' foreground, in a nametable at VRAM $4000.
; That gap is tiles $200-$27F, between the level art and the sphere art.
; Tiles $400-$47F stay the spheres and bumpers.

GlowSplit_NewGame:
		move.w	#$1400,(Current_zone_and_act).w
		move.w	#$1400,(Apparent_zone_and_act).w
		clr.w	(Player_option).w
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
		move.w	(Distance_from_top).w,d3
		jsr	(MoveCameraY).l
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

; After vblank has emptied Plane_buffer, draw Tails' new rows into it.
GlowSplit_UploadP2:
		tst.w	(Glowing_split_flag).w
		beq.w	.ret
		lea	(Plane_buffer).w,a0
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
