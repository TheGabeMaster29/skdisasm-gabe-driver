; FBZ1 split-screen co-op. Included only when SplitScreenCoop is set.
; The top half is the normal campaign view. The bottom half is player 2's
; foreground, drawn into a 64x32 nametable at $8000 and shown by HInt.
; Plane B stays shared. Tails keeps the campaign AI unless pad 2 is held.

; VRAM moves while the $8000 nametable covers tiles $400-$47F.
; Misc art used to start at $379 and run through $493, so it is shifted
; down into the gap after FBZ's level art. That covers the old outdoors
; and egg-capsule slots, which move to holes that are not nametables.
FBZ_Misc_Old		= $379
FBZ_Misc_Tiles		= 283
FBZ_Misc_New		= $2D1
FBZ_Out_Old		= $2E5
FBZ_Out_Tiles		= 120
FBZ_Out_New		= $580
FBZ_Star_Old		= $5E4
FBZ_Star_Tiles		= 28
FBZ_Star_New		= $6E3

; d2 = VRAM byte address. Remaps a transfer that would land in the
; player 2 nametable or in a slot that move displaced.
SplitScreen_MapVRAM:
		tst.w	(Split_screen_flag).w
		beq.s	.ret
		cmp.w	#tiles_to_bytes(FBZ_Star_Old),d2
		blo.s	.outdoors
		cmp.w	#tiles_to_bytes(FBZ_Star_Old+FBZ_Star_Tiles),d2
		bhs.s	.outdoors
		sub.w	#tiles_to_bytes(FBZ_Star_Old),d2
		add.w	#tiles_to_bytes(FBZ_Star_New),d2
		rts
.outdoors:
		cmp.w	#tiles_to_bytes(FBZ_Out_Old),d2
		blo.s	.misc
		cmp.w	#tiles_to_bytes(FBZ_Out_Old+FBZ_Out_Tiles),d2
		bhs.s	.egg
		sub.w	#tiles_to_bytes(FBZ_Out_Old),d2
		add.w	#tiles_to_bytes(FBZ_Out_New),d2
		rts
.egg:
		cmp.w	#tiles_to_bytes($35D),d2
		blo.s	.misc
		cmp.w	#tiles_to_bytes($35D+28),d2
		bhs.s	.misc
		rts
.misc:
		cmp.w	#tiles_to_bytes(FBZ_Misc_Old),d2
		blo.s	.ret
		cmp.w	#tiles_to_bytes(FBZ_Misc_Old+FBZ_Misc_Tiles),d2
		bhs.s	.ret
		sub.w	#tiles_to_bytes(FBZ_Misc_Old),d2
		add.w	#tiles_to_bytes(FBZ_Misc_New),d2
.ret:
		rts

; d5 = art_tile word. Same moves as SplitScreen_MapVRAM.
SplitScreen_MapArtTile:
		tst.w	(Split_screen_flag).w
		beq.s	.ret
		move.w	d2,-(sp)
		move.w	d5,d2
		andi.w	#tile_mask,d2
		cmpi.w	#$800,d2
		bhs.s	.done
		lsl.w	#5,d2
		bsr.w	SplitScreen_MapVRAM
		lsr.w	#5,d2
		andi.w	#tile_mask,d2
		andi.w	#$F800,d5
		or.w	d2,d5
.done:
		move.w	(sp)+,d2
.ret:
		rts

; After the campaign screen events: upload player 1's rows now, draw
; player 2's foreground into $8000, and point the lower hscroll lines
; at player 2's camera.
; Called from ScreenEvents. Scroll only. Tile rows are uploaded
; from the level loop, after vblank has emptied Plane_buffer.
SplitScreen_AfterEvents:
		tst.w	(Split_screen_flag).w
		beq.s	.ret
		bsr.w	SplitScreen_PatchHScroll
		bsr.w	SplitScreen_SetVScroll
.ret:
		rts

SplitScreen_UploadP2:
		tst.w	(Split_screen_flag).w
		beq.s	.ret
		lea	(Plane_buffer).w,a0
		lea	(Block_table).w,a2
		lea	(Level_layout_main).w,a3
		move.w	#$8000,d7
		bsr.w	SplitScreen_DrawFG
		jsr	(VInt_DrawLevel).l
.ret:
		rts

SplitScreen_DrawFG:
		move.w	(Camera_X_pos_P2).w,(Camera_X_pos_P2_copy).w
		move.w	(Camera_Y_pos_P2).w,(Camera_Y_pos_P2_copy).w
		lea	(Camera_X_pos_P2_copy).w,a6
		lea	(Camera_X_pos_P2_rounded).w,a5
		move.w	(Camera_Y_pos_P2_copy).w,d1
		moveq	#$F,d6
		jsr	(Draw_TileColumn).l
		lea	(Camera_Y_pos_P2_copy).w,a6
		lea	(Camera_Y_pos_P2_rounded).w,a5
		move.w	(Camera_X_pos_P2_copy).w,d1
		moveq	#$15,d6
		jsr	(Draw_TileRow).l
		rts

; Player 2 follows Tails with the campaign camera, not the competition
; one (that one adds $400, the competition layout's base).
SplitScreen_MoveCameras:
		tst.w	(Split_screen_flag).w
		beq.s	.ret
		tst.l	(Player_2).w
		beq.s	.ret
		move.l	(Camera_min_X_pos).w,(Camera_min_X_pos_P2).w
		move.l	(Camera_min_Y_pos).w,(Camera_min_Y_pos_P2).w
		move.w	(Distance_from_top).w,(Distance_from_top_P2).w
		tst.b	(Scroll_lock_P2).w
		bne.s	.ret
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
.ret:
		rts

; Bottom 112 lines: one FG scroll and a half-speed BG scroll.
SplitScreen_PatchHScroll:
		lea	(H_scroll_buffer+(112*4)).w,a1
		move.w	(Camera_X_pos_P2).w,d0
		move.w	d0,d1
		asr.w	#1,d1
		neg.w	d0
		neg.w	d1
		swap	d0
		move.w	d1,d0
		moveq	#112-1,d2
.loop:
		move.l	d0,(a1)+
		dbf	d2,.loop
		rts

; HInt fires on line 112, so player 2's scroll is "line 0" minus 112.
SplitScreen_SetVScroll:
		move.w	(Camera_Y_pos_P2).w,d0
		subi.w	#112,d0
		move.w	d0,(V_scroll_value_P2).w
		move.w	(Camera_Y_pos_P2).w,d0
		asr.w	#1,d0
		subi.w	#112,d0
		move.w	d0,(V_scroll_value_BG_P2).w
		move.l	(V_scroll_value_P2).w,(V_scroll_value_P2_copy).w
		rts

; Fill player 2's nametable with the same view player 1 just drew.
SplitScreen_InitPlanes:
		tst.w	(Split_screen_flag).w
		beq.s	.ret
		move.w	(Camera_X_pos).w,(Camera_X_pos_P2).w
		move.w	(Camera_Y_pos).w,(Camera_Y_pos_P2).w
		move.w	(Camera_X_pos).w,(Camera_X_pos_P2_copy).w
		move.w	(Camera_Y_pos).w,(Camera_Y_pos_P2_copy).w
		move.w	(Camera_X_pos).w,(Camera_X_pos_P2_rounded).w
		move.w	(Camera_Y_pos).w,(Camera_Y_pos_P2_rounded).w
		move.w	(Camera_min_X_pos).w,(Camera_min_X_pos_P2).w
		move.w	(Camera_max_X_pos).w,(Camera_max_X_pos_P2).w
		move.w	(Camera_min_Y_pos).w,(Camera_min_Y_pos_P2).w
		move.w	(Camera_max_Y_pos).w,(Camera_max_Y_pos_P2).w
		move.w	(Distance_from_top).w,(Distance_from_top_P2).w
		lea	(Plane_buffer).w,a0
		lea	(Block_table).w,a2
		lea	(Level_layout_main).w,a3
		move.w	(Camera_Y_pos).w,d0
		andi.w	#$FFF0,d0
		move.w	#$8000,d7
		jsr	(Refresh_PlaneFull).l
.ret:
		rts

; New game on this prototype starts as Sonic and Tails in FBZ1.
SplitScreen_NewGameStart:
		move.w	#$400,(Current_zone_and_act).w
		move.w	#$400,(Apparent_zone_and_act).w
		clr.w	(Player_option).w
		rts

; Act change out of FBZ1: one screen again, hint off, plane A restored.
SplitScreen_Leave:
		clr.w	(Split_screen_flag).w
		clr.w	(Split_screen_hud_y).w
		move.w	#$8230,(VDP_control_port).l
		move.w	#$8407,(VDP_control_port).l
		move.w	#$8004,(VDP_control_port).l
		move.w	#$8AFF,(H_int_counter_command).w
		move.w	#$8AFF,(VDP_control_port).l
		rts
