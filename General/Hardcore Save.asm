; Hardcore separate save slots (3 × $A) in SRAM $4843 block. Retail SK/S3 SRAM untouched.
; Runtime mirror in Competition_saved_data (Hardcore and Competition never overlap).

Hardcore_SlotStride = $A
Hardcore_SramDataWords = bytesToWcnt(SRAM_hardcore_size)-2
Hardcore_StackBytes = (SRAM_hardcore_size+3)&$FFFFFFFC

Hardcore_SaveData_Default:
		dc.w  $8000,     0,     0,     0,  $300
		dc.w  $8000,     0,     0,     0,  $300
		dc.w  $8000,     0,     0,     0,  $300

Hardcore_BindSlotToObject:
		tst.b	(Hardcore_Mode).w
		beq.s	.hc_retail_slot
		move.l	a0,-(sp)
		moveq	#0,d1
		move.b	$2E(a0),d1
		cmpi.b	#3,d1
		bhi.s	.hc_retail_slot_pop
		mulu.w	#Hardcore_SlotStride,d1
		lea	(Hardcore_saved_data).w,a0
		adda.w	d1,a0
		move.l	a0,d1
		movea.l	(sp)+,a0
		move.l	d1,$30(a0)
		rts
.hc_retail_slot_pop:
		movea.l	(sp)+,a0
.hc_retail_slot:
		moveq	#0,d0
		move.b	$2E(a0),d0
		mulu.w	#$A,d0
		addi.l	#Saved_data,d0
		move.l	d0,$30(a0)
		rts

Hardcore_ValidateSavePtrA1:
		tst.b	(Hardcore_Mode).w
		beq.s	locret_HcValBad
		move.l	a1,d0
		beq.s	locret_HcValBad
		lea	(Hardcore_saved_data).w,a0
		cmpa.l	a0,a1
		blo.s	locret_HcValBad
		lea	(Hardcore_saved_data_end).w,a0
		cmpa.l	a0,a1
		bhs.s	locret_HcValBad
		moveq	#1,d0
		rts
locret_HcValBad:
		clr.b	d0
		rts

Hardcore_LoadSaves:
		tst.b	(Hardcore_Mode).w
		beq.s	locret_HcLoad
		movem.l	d0-d2/a2,-(sp)
		sub.l	#Hardcore_StackBytes,sp
		movea.l	sp,a2
		lea	(SRAM_hardcore).l,a0
		lea	(SRAM_hardcore_backup).l,a1
		moveq	#bytesToWcnt(SRAM_hardcore_size),d0
		move.w	#$4843,d1
		jsr	(Get_From_SRAM).l
		bne.s	.hc_init_stack
		lea	(Hardcore_saved_data).w,a0
		movea.l	sp,a1
		moveq	#Hardcore_SramDataWords-1,d0
.hc_copyin:
		move.w	(a1)+,(a0)+
		dbf	d0,.hc_copyin
		lea	(Hardcore_saved_data).w,a0
		moveq	#3-1,d0
.hc_chk:
		tst.b	(a0)
		bpl.w	.hc_done_stack
		lea	Hardcore_SlotStride(a0),a0
		dbf	d0,.hc_chk
		bra.s	.hc_done_stack
.hc_init_stack:
		lea	Hardcore_SaveData_Default(pc),a0
		lea	(Hardcore_saved_data).w,a1
		moveq	#Hardcore_SramDataWords-1,d0
.init:
		move.w	(a0)+,(a1)+
		dbf	d0,.init
		jsr	Write_HardcoreSaveGame(pc)
.hc_done_stack:
		add.l	#Hardcore_StackBytes,sp
		movem.l	(sp)+,d0-d2/a2
locret_HcLoad:
		rts

Hardcore_WriteProgressFromPlay:
		tst.b	(Hardcore_Mode).w
		beq.s	locret_HcWrProg
		move.l	(Save_pointer).w,d0
		beq.s	locret_HcWrProg
		movea.l	d0,a1
		jsr	Hardcore_ValidateSavePtrA1(pc)
		tst.b	d0
		beq.s	locret_HcWrProg
		movea.l	(Save_pointer).w,a1
		tst.b	(a1)
		bpl.s	.hc_wr_active
		clr.b	(a1)
.hc_wr_active:
		bset	#7,(a1)
		move.b	(Current_zone).w,d0
		move.b	d0,3(a1)
		moveq	#0,d0
		move.w	(Player_option).w,d0
		lsl.b	#4,d0
		move.b	2(a1),d1
		andi.b	#$F,d1
		or.b	d1,d0
		move.b	d0,2(a1)
		move.b	(Life_count).w,8(a1)
		clr.b	9(a1)
		st	(SRAM_mask_interrupts_flag).w
		jsr	Write_HardcoreSaveGame(pc)
locret_HcWrProg:
		rts

Write_HardcoreSaveGame:
		move.l	a0,-(sp)
		move.w	d7,-(sp)
		movem.l	d0-d2/a0-a2,-(sp)
		sub.l	#Hardcore_StackBytes,sp
		lea	(Hardcore_saved_data).w,a0
		movea.l	sp,a2
		moveq	#Hardcore_SramDataWords-1,d0
.pack:
		move.w	(a0)+,(a2)+
		dbf	d0,.pack
		move.w	#$4843,(a2)+
		lea	(SRAM_hardcore).l,a0
		lea	(SRAM_hardcore_backup).l,a1
		movea.l	sp,a2
		moveq	#bytesToWcnt(SRAM_hardcore_size),d0
		jsr	(Write_SRAM).l
		add.l	#Hardcore_StackBytes,sp
		movem.l	(sp)+,d0-d2/a0-a2
		move.w	(sp)+,d7
		movea.l	(sp)+,a0
		rts