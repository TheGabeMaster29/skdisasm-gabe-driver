; ---------------------------------------------------------------
; Runtime drum kit cycle
; ---------------------------------------------------------------
; Edit this file the same way as DAC_Remap.asm. Each line is one drum:
;
;	kit	dSnareS3, dSnare_S1		; Snare
;
; The name on the left is the drum already written in the song.
; The name on the right is the Mega PCM sample to play. A drum that
; is not listed keeps the sample DAC_Remap.asm gave it. S1P is the
; exception: a drum missing there uses the S2 line instead.
;
; Live kit is DAC_DrumKit (per-song from Song_Kit_Table / audition).
; DAC_ApplyKit runs only when a new hit is sent. It does not write to the
; Z80, so the sample already playing finishes on the old kit.
;
; Stored ids stay 0 S3K, 1 S2, 2 S1P, 3 S2P. HQ2 is 4, added at the
; end so a save that stored 0-3 still names those kits. The menu opens
; on S3K because that id is 0. Right walks HQ2, S1P, S2P, S2, then S3K.
; Left is the reverse. On-screen names are "S3K", "S2 ", "S1P", "S2P",
; and "HQ2".
;	S3K	retail S3/S&K. The two S3D-only drums use their own samples.
;	S2	S1 kick, snare, and timpani, plus S2 clap/scratch/tom/bongo.
;		The table label is DACKit_ListS12. Unchanged by S2P.
;	S1P	the S2 kit, with kick, snare, timpani, and the "Go!" snare
;		at the Sonic 1 prototype pitches. Clap, scratch, and toms
;		are the Simon Wai samples, listed here so they win before
;		the S2 fallthrough. Bongos stay the retail S2 samples.
;	S2P	retail S2 kick, snare, and timpani (the same table rows the
;		S2 kit already uses). Simon Wai clap, scratch, and toms.
;		No prototype bongo, so wood blocks stay retail S2.
;	HQ2	the S2 kit's retail drums from the matched HQ masters.
;		"Go!" and Bass Hey stay on today's mixes. The mid-pitch
;		snare stays the Sonic 1 prototype sample. S1P and S2P
;		are not retargeted.

	if (SMPS_S1DACSamples<>1)|(SMPS_S2DACSamples<>1)|(SMPS_S3DACSamples<>1)|(SMPS_SKDACSamples<>1)|(SMPS_S3DDACSamples<>1)
		fatal "DAC kit cycle needs the S1, S2, S3, S&K, and S3D sample banks enabled in Settings.asm"
	endif
	if SMPS_SCDACSamples<>0
		fatal "DAC kit cycle has no Sonic Crackers lines"
	endif

kit macro song, sample
	dc.b	song, sample
	endm

DACKit_Lists:
	dc.l	DACKit_ListS3K
	dc.l	DACKit_ListS12
	dc.l	DACKit_ListS1P
	dc.l	DACKit_ListS2P
	dc.l	DACKit_ListHQ2
	if (*-DACKit_Lists)/4<>(DACKit__Last+1)
		fatal "DACKit_Lists size"
	endif

; ---------------------------------------------------------------
; S3K — Sonic 3 / S&K, plus the two drums that exist only in S3D
; ---------------------------------------------------------------
; Every other song drum stays on the retail sample from DAC_Remap.asm.
; S3/S&K tracks do not use these two ids. An imported S3D track plays
; them as the S3D recordings and plays every shared id as retail S3/S&K.
DACKit_ListS3K:
	kit	dFinalFightMetalCrash,	dFinalFightMetalCrash_S3D	; Final Fight metal crash
	kit	dIntroKick,		dIntroKick_S3D			; Intro kick
	dc.b	0
	even

; ---------------------------------------------------------------
; S12 — Sonic 1 and Sonic 2 as one kit
; ---------------------------------------------------------------
; Kick, snare, and timpani are the shared S1/S2 recordings.
; Clap, scratch, toms, and bongos are the Sonic 2 samples.
; Cymbals, metal hits, and voice samples are not listed.
; S1P uses every line here that it does not replace.
DACKit_ListS12:
	kit	dKickS3,		dKick_S1			; Kick
	kit	dKick,			dKick_S1			; Kick (S1/S2 id)
	kit	dLooseKick,		dKick_S1			; Loose kick
	kit	dModLooseKick,		dKick_S1			; Mod loose kick
	kit	dHipHopHitKick,		dKick_S1			; Hip hop hit kick
	kit	dHipHopHitPowerKick,	dKick_S1			; Hip hop power kick
	kit	dDanceStyleKick,	dKick_S1			; Dance-style kick
	kit	dHipHopHitKick2,	dKick_S1			; Hip hop hit kick 2
	kit	dPowerKick2,		dKick_S1			; Power kick 2
	kit	dPowerKickHit,		dKick_S1			; Power kick hit
	kit	dLowPowerKickHit,	dKick_S1			; Low power kick hit
	kit	dLowerPowerKickHit,	dKick_S1			; Lower power kick hit
	kit	dLowestPowerKickHit,	dKick_S1			; Lowest power kick hit

	kit	dSnareS3,		dSnare_S1			; Snare
	kit	dSnare,			dSnare_S1			; Snare (S1/S2 id)
	kit	dMuffledSnare,		dSnare_S1			; Muffled snare
	kit	dMidpitchSnare,		dSnare_S1P			; Mid-pitch snare (S1 prototype snare, 16433 Hz)
	kit	dQuickLooseSnare,	dSnare_S1			; Quick loose snare
	kit	dDanceSnare,		dSnare_S1			; Dance snare
	kit	dSnareGo,		dGoSnare_S2			; Snare + "Go!" (Launch Base)
	kit	dBassHeySnare,		dBassHeySnare_S2		; Bass Hey + S2 snare
	kit	dQuickHit,		dClap_S2			; Quick hit

	kit	dTimpani,		dTimpani_S1			; Timpani
	kit	dHiTimpaniS3,		dHiTimpani_S1			; Hi-timpani
	kit	dHiTimpani,		dHiTimpani_S1			; Hi-timpani (S1/S2 id)
	kit	dMidTimpaniS3,		dMidTimpani_S1			; Mid-timpani
	kit	dMidTimpani,		dMidTimpani_S1			; Mid-timpani (S1/S2 id)
	kit	dLowTimpaniS3,		dLowTimpani_S1			; Low-timpani
	kit	dLowTimpani,		dLowTimpani_S1			; Low-timpani (S1/S2 id)
	kit	dVLowTimpani,		dVLowTimpani_S1			; Very low-timpani

	kit	dHighTom,		dHiTom_S2			; Hi-tom
	kit	dMidTomS3,		dMidTom_S2			; Mid-tom
	kit	dLowTomS3,		dLowTom_S2			; Low-tom
	kit	dFloorTomS3,		dFloorTom_S2			; Floor tom
	kit	dElectricHighTom,	dHiTom_S2			; Electric hi-tom
	kit	dElectricMidTom,	dMidTom_S2			; Electric mid-tom
	kit	dElectricLowTom,	dLowTom_S2			; Electric low-tom
	kit	dElectricFloorTom,	dFloorTom_S2			; Electric floor tom
	kit	dPowerTom,		dMidTom_S2			; Power tom

	kit	dClapS3,		dClap_S2			; Clap
	kit	dLowerEchoedClapHit,	dClap_S2			; Lower echoed clap hit
	kit	dEchoedClapHit_S3,	dClap_S2			; Echoed clap hit (S3)
	kit	dLowerEchoedClapHit_S3,	dClap_S2			; Lower echoed clap hit (S3)

	kit	dScratchS3,		dScratch_S2			; Scratch

	kit	dHiWoodBlock,		dHighBongo_S2			; Hi-wood block
	kit	dLowWoodBlock,		dLowBongo_S2			; Low-wood block
	dc.b	0
	even

; ---------------------------------------------------------------
; S1P — prototype lines that differ from the S2 table
; ---------------------------------------------------------------
; This kit is the S2 table plus the lines below. DAC_ApplyKit
; reads this list first. A drum that is not here uses the S2 line.
; Kick, snare, and timpani stay the Sonic 1 prototype pitches.
; Clap, scratch, and toms are Simon Wai, ahead of the retail S2
; fallthrough. Bongos are not listed, so they stay retail S2.
; The mid-pitch snare is already the prototype recording on S2.
DACKit_ListS1P:
	kit	dKickS3,		dKick_S1P			; Kick
	kit	dKick,			dKick_S1P			; Kick (S1/S2 id)
	kit	dLooseKick,		dKick_S1P			; Loose kick
	kit	dModLooseKick,		dKick_S1P			; Mod loose kick
	kit	dHipHopHitKick,		dKick_S1P			; Hip hop hit kick
	kit	dHipHopHitPowerKick,	dKick_S1P			; Hip hop power kick
	kit	dDanceStyleKick,	dKick_S1P			; Dance-style kick
	kit	dHipHopHitKick2,	dKick_S1P			; Hip hop hit kick 2
	kit	dPowerKick2,		dKick_S1P			; Power kick 2
	kit	dPowerKickHit,		dKick_S1P			; Power kick hit
	kit	dLowPowerKickHit,	dKick_S1P			; Low power kick hit
	kit	dLowerPowerKickHit,	dKick_S1P			; Lower power kick hit
	kit	dLowestPowerKickHit,	dKick_S1P			; Lowest power kick hit

	kit	dSnareS3,		dSnare_S1P			; Snare
	kit	dSnare,			dSnare_S1P			; Snare (S1/S2 id)
	kit	dMuffledSnare,		dSnare_S1P			; Muffled snare
	kit	dQuickLooseSnare,	dSnare_S1P			; Quick loose snare
	kit	dDanceSnare,		dSnare_S1P			; Dance snare
	kit	dSnareGo,		dGoSnare_S1P			; Snare + "Go!" (Launch Base, proto snare)
	kit	dBassHeySnare,		dBassHeySnare_S1P		; Bass Hey + prototype snare

	kit	dTimpani,		dTimpani_S1P			; Timpani
	kit	dHiTimpaniS3,		dHiTimpani_S1P			; Hi-timpani
	kit	dHiTimpani,		dHiTimpani_S1P			; Hi-timpani (S1/S2 id)
	kit	dMidTimpaniS3,		dMidTimpani_S1P			; Mid-timpani
	kit	dMidTimpani,		dMidTimpani_S1P			; Mid-timpani (S1/S2 id)
	kit	dLowTimpaniS3,		dLowTimpani_S1P			; Low-timpani
	kit	dLowTimpani,		dLowTimpani_S1P			; Low-timpani (S1/S2 id)
	kit	dVLowTimpani,		dVLowTimpani_S1P		; Very low-timpani

	; Simon Wai clap, toms, and scratch. Listed before the S2
	; fallthrough so these win over retail S2. Bongos are not here.
	kit	dQuickHit,		dClap_S2P			; Quick hit
	kit	dHighTom,		dHiTom_S2P			; Hi-tom
	kit	dMidTomS3,		dMidTom_S2P			; Mid-tom (same take and pitch as hi-tom)
	kit	dLowTomS3,		dLowTom_S2P			; Low-tom
	kit	dFloorTomS3,		dFloorTom_S2P			; Floor tom
	kit	dElectricHighTom,	dHiTom_S2P			; Electric hi-tom
	kit	dElectricMidTom,	dMidTom_S2P			; Electric mid-tom
	kit	dElectricLowTom,	dLowTom_S2P			; Electric low-tom
	kit	dElectricFloorTom,	dFloorTom_S2P			; Electric floor tom
	kit	dPowerTom,		dMidTom_S2P			; Power tom
	kit	dClapS3,		dClap_S2P			; Clap
	kit	dLowerEchoedClapHit,	dClap_S2P			; Lower echoed clap hit
	kit	dEchoedClapHit_S3,	dClap_S2P			; Echoed clap hit (S3)
	kit	dLowerEchoedClapHit_S3,	dClap_S2P			; Lower echoed clap hit (S3)
	kit	dScratchS3,		dScratch_S2P			; Scratch
	dc.b	0
	even

; ---------------------------------------------------------------
; S2P — Simon Wai clap, toms, and scratch; retail S2 everywhere else
; ---------------------------------------------------------------
; Kick, snare, and timpani are the retail S2 table rows (dac81 and
; the rest). Those bytes are what Sonic 2 plays; the prototype takes
; match them, so this list does not add another copy. Clap, scratch,
; and toms are Sample 3, 4, and 6. $86 and $8C are that tom at pitch
; $0A. There is no prototype bongo. The "Go!" and Bass Hey mixes and
; the mid-pitch snare stay what the S2 kit already uses.
DACKit_ListS2P:
	kit	dKickS3,		dKick_S2
	kit	dKick,			dKick_S2
	kit	dLooseKick,		dKick_S2
	kit	dModLooseKick,		dKick_S2
	kit	dHipHopHitKick,		dKick_S2
	kit	dHipHopHitPowerKick,	dKick_S2
	kit	dDanceStyleKick,	dKick_S2
	kit	dHipHopHitKick2,	dKick_S2
	kit	dPowerKick2,		dKick_S2
	kit	dPowerKickHit,		dKick_S2
	kit	dLowPowerKickHit,	dKick_S2
	kit	dLowerPowerKickHit,	dKick_S2
	kit	dLowestPowerKickHit,	dKick_S2

	kit	dSnareS3,		dSnare_S2
	kit	dSnare,			dSnare_S2
	kit	dMuffledSnare,		dSnare_S2
	kit	dMidpitchSnare,		dSnare_S1P
	kit	dQuickLooseSnare,	dSnare_S2
	kit	dDanceSnare,		dSnare_S2
	kit	dSnareGo,		dGoSnare_S2
	kit	dBassHeySnare,		dBassHeySnare_S2
	kit	dQuickHit,		dClap_S2P

	kit	dHighTom,		dHiTom_S2P
	kit	dMidTomS3,		dMidTom_S2P
	kit	dLowTomS3,		dLowTom_S2P
	kit	dFloorTomS3,		dFloorTom_S2P
	kit	dElectricHighTom,	dHiTom_S2P
	kit	dElectricMidTom,	dMidTom_S2P
	kit	dElectricLowTom,	dLowTom_S2P
	kit	dElectricFloorTom,	dFloorTom_S2P
	kit	dPowerTom,		dMidTom_S2P

	kit	dClapS3,		dClap_S2P
	kit	dLowerEchoedClapHit,	dClap_S2P
	kit	dEchoedClapHit_S3,	dClap_S2P
	kit	dLowerEchoedClapHit_S3,	dClap_S2P

	kit	dScratchS3,		dScratch_S2P

	kit	dHiWoodBlock,		dHighBongo_S2
	kit	dLowWoodBlock,		dLowBongo_S2
	dc.b	0
	even

; ---------------------------------------------------------------
; HQ2 — matched HQ masters, retail S2 pitches
; ---------------------------------------------------------------
; Same song drums as the S2 list. "Go!" and Bass Hey keep the mixes
; already in the ROM. The mid-pitch snare keeps the S1 prototype
; sample. Prototype clap, scratch, and toms are not in this list.
DACKit_ListHQ2:
	kit	dKickS3,		dKick_HQ2
	kit	dKick,			dKick_HQ2
	kit	dLooseKick,		dKick_HQ2
	kit	dModLooseKick,		dKick_HQ2
	kit	dHipHopHitKick,		dKick_HQ2
	kit	dHipHopHitPowerKick,	dKick_HQ2
	kit	dDanceStyleKick,	dKick_HQ2
	kit	dHipHopHitKick2,	dKick_HQ2
	kit	dPowerKick2,		dKick_HQ2
	kit	dPowerKickHit,		dKick_HQ2
	kit	dLowPowerKickHit,	dKick_HQ2
	kit	dLowerPowerKickHit,	dKick_HQ2
	kit	dLowestPowerKickHit,	dKick_HQ2

	kit	dSnareS3,		dSnare_HQ2
	kit	dSnare,			dSnare_HQ2
	kit	dMuffledSnare,		dSnare_HQ2
	kit	dMidpitchSnare,		dSnare_S1P
	kit	dQuickLooseSnare,	dSnare_HQ2
	kit	dDanceSnare,		dSnare_HQ2
	kit	dSnareGo,		dGoSnare_S2
	kit	dBassHeySnare,		dBassHeySnare_S2
	kit	dQuickHit,		dClap_HQ2

	kit	dTimpani,		dTimpani_HQ2
	kit	dHiTimpaniS3,		dHiTimpani_HQ2
	kit	dHiTimpani,		dHiTimpani_HQ2
	kit	dMidTimpaniS3,		dMidTimpani_HQ2
	kit	dMidTimpani,		dMidTimpani_HQ2
	kit	dLowTimpaniS3,		dLowTimpani_HQ2
	kit	dLowTimpani,		dLowTimpani_HQ2
	kit	dVLowTimpani,		dVLowTimpani_HQ2

	kit	dHighTom,		dHiTom_HQ2
	kit	dMidTomS3,		dMidTom_HQ2
	kit	dLowTomS3,		dLowTom_HQ2
	kit	dFloorTomS3,		dFloorTom_HQ2
	kit	dElectricHighTom,	dHiTom_HQ2
	kit	dElectricMidTom,	dMidTom_HQ2
	kit	dElectricLowTom,	dLowTom_HQ2
	kit	dElectricFloorTom,	dFloorTom_HQ2
	kit	dPowerTom,		dMidTom_HQ2

	kit	dClapS3,		dClap_HQ2
	kit	dLowerEchoedClapHit,	dClap_HQ2
	kit	dEchoedClapHit_S3,	dClap_HQ2
	kit	dLowerEchoedClapHit_S3,	dClap_HQ2

	kit	dScratchS3,		dScratch_HQ2

	kit	dHiWoodBlock,		dHighBongo_HQ2
	kit	dLowWoodBlock,		dLowBongo_HQ2
	dc.b	0
	even

; ---------------------------------------------------------------------------
; Substitute d2.b from the current kit's list. On S1P, a miss
; continues in the S2 list. No list entry means leave d2 alone.
; Does not start, stop, or rewrite a playing sample.
; ---------------------------------------------------------------------------
DAC_ApplyKit:
	moveq	#0,d0
	move.b	(DAC_DrumKit).w,d0
	cmpi.b	#DACKit__Last,d0
	bhi.s	.keep
	movem.l	d0-d1/a0,-(sp)
	lea	(DACKit_Lists).l,a0
	lsl.w	#2,d0
	movea.l	(a0,d0.w),a0

.walk:
	move.b	(a0)+,d1
	beq.s	.miss
	cmp.b	d1,d2
	beq.s	.hit
	addq.w	#1,a0
	bra.s	.walk

.hit:
	move.b	(a0),d2
	bra.s	.pop

.miss:
	; d0 is the kit id shifted to a long index. Only S1P continues
	; into the S2 table. Clearing d0 stops that walk from chaining.
	cmpi.w	#(DACKit_S1P*4),d0
	bne.s	.pop
	moveq	#0,d0
	lea	(DACKit_ListS12).l,a0
	bra.s	.walk

.pop:
	movem.l	(sp)+,d0-d1/a0

.keep:
	rts
; End of function DAC_ApplyKit
