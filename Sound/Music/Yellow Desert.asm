; Yellow Desert. Sound test $3F. PSG is transcribed from the final VGM:
; PSG3 is the only PSG line until 38.6 s. PSG1 and PSG2 stay silent
; until then, so they do not double the lead. Drums are dKickS3/dSnareS3
; so the S3K kit is the default and the S2/S1P kits can remap them.
; Lead patch $03 is the final VGM voice. PSG3 is tone channel 3
; from that VGM. Operators are swapped into Clone Driver order
; (smpsVc op1 is written to YM op4) so the registers match the VGM.
; The loop is the whole song, 4627 ticks, back to each channel's start.
; The long recording repeats every 4627 ticks and has no separate intro.
; Each FM track clears its volume before that jump so the next pass
; starts at the same level.
; The DAC pattern is every hit in one pass of the long VGM.
; Each start is the median of passes 2-8, rounded to the nearest tick.
; The total is still 4627 ticks, so the loop matches the other channels.
; dBassHeySnare is Bass Hey plus a snare, both at full level, with only
; the overflowing samples limited. It is not in this pattern yet.
; Write dBassHeySnare on a hit and the drum kit picks the snare:
; S3K plays dBassHeySnare_S3, S2 plays dBassHeySnare_S2, S1P plays dBassHeySnare_S1P.
YellowDesert_Header:
	smpsHeaderStartSong	3
	smpsHeaderVoice	YellowDesert_Patches
	smpsHeaderChan	$06, $03
	smpsHeaderTempo	$01, $00
	smpsHeaderDAC	YellowDesert_DAC1, $00, $00
	smpsHeaderFM	YellowDesert_FM1, $00, $00
	smpsHeaderFM	YellowDesert_FM2, $00, $00
	smpsHeaderFM	YellowDesert_FM3, $00, $00
	smpsHeaderFM	YellowDesert_FM4, $00, $00
	smpsHeaderFM	YellowDesert_FM5, $00, $00
	smpsHeaderPSG	YellowDesert_PSG1, $00, $00, $00, $00
	smpsHeaderPSG	YellowDesert_PSG2, $00, $00, $00, $00
	smpsHeaderPSG	YellowDesert_PSG3, $00, $00, $00, $00
YellowDesert_PSG3:
	smpsPSGvoice	$00
	dc.b	nD3, $08, nEb3, $08, nRst, $08, nFs3, $08
	dc.b	nRst, $08, nG3, $08, nRst, $08, nC3, $04
	dc.b	nD3, $04, nEb3, $40, nD3, $08, nEb3, $08
	dc.b	nRst, $08, nFs3, $08, nRst, $08, nG3, $08
	dc.b	nRst, $08, nEb3, $04, nFs3, $04, nBb3, $20
	dc.b	nA3, $21, nD3, $08, nEb3, $08, nRst, $08
	dc.b	nFs3, $08, nRst, $08, nG3, $08, nRst, $08
	dc.b	nC3, $04, nD3, $04, nEb3, $40, nD3, $08
	dc.b	nEb3, $08, nRst, $08, nFs3, $08, nRst, $08
	dc.b	nG3, $08, nRst, $08, nEb3, $04, nFs3, $04
	dc.b	nBb3, $20, nA3, $21, nC3, $38, nRst, $08
	smpsDetune	$01
	dc.b	nBb2, $08
	smpsDetune	$00
	dc.b	nC3, $08, nD3, $08, nEb3, $08, nC4, $08
	dc.b	nRst, $08, nBb3, $08, nRst, $08, nA3, $10
	dc.b	nRst, $10, nG3, $10, nRst, $08, nFs3, $04
	dc.b	nG3, $04, nFs3, $41, nG2, $18
	smpsDetune	$01
	dc.b	nEb1, $04, nFs1, $04, nG1, $20, nBb2, $20
	smpsDetune	$00
	dc.b	nC3, $20, nEb3, $10, nD3, $04, nEb3, $04
	dc.b	nD3, $08, nC3, $10
	smpsDetune	$01
	dc.b	nBb2, $10
	smpsDetune	$00
	dc.b	nA2, $10, nFs2, $08, nRst, $08, nG2, $08
	dc.b	nFs2, $08, nG2, $08, nRst, $09, nG2, $18
	smpsDetune	$01
	dc.b	nEb1, $04, nFs1, $04, nG1, $20, nBb2, $20
	smpsDetune	$00
	dc.b	nC3, $20, nEb3, $10, nD3, $04, nEb3, $04
	dc.b	nD3, $08, nC3, $10
	smpsDetune	$01
	dc.b	nBb2, $10
	smpsDetune	$00
	dc.b	nG2, $10, nFs2, $04, nG2, $04, nFs2, $08
	smpsDetune	$01
	dc.b	nEb2, $10
	smpsDetune	$00
	dc.b	nD2, $11, nG2, $18
	smpsDetune	$01
	dc.b	nEb1, $04, nFs1, $04, nG1, $20, nBb2, $20
	smpsDetune	$00
	dc.b	nC3, $20, nEb3, $10, nD3, $04, nEb3, $04
	dc.b	nD3, $08, nC3, $10
	smpsDetune	$01
	dc.b	nBb2, $10
	smpsDetune	$00
	dc.b	nA2, $10, nFs2, $08, nRst, $08, nG2, $08
	dc.b	nFs2, $08, nG2, $08, nRst, $09, nG2, $18
	smpsDetune	$01
	dc.b	nEb1, $04, nFs1, $04, nG1, $20, nBb2, $20
	smpsDetune	$00
	dc.b	nC3, $20, nEb3, $10, nD3, $04, nEb3, $04
	dc.b	nD3, $08, nC3, $10
	smpsDetune	$01
	dc.b	nBb2, $10
	smpsDetune	$00
	dc.b	nG2, $10, nFs2, $04, nG2, $04, nFs2, $08
	smpsDetune	$01
	dc.b	nEb2, $10
	smpsDetune	$00
	dc.b	nD2, $11, nEb3, $08, nD3, $08, nEb3, $08
	dc.b	nRst, $08, nC3, $08, nRst, $08
	smpsDetune	$01
	dc.b	nBb2, $08, nRst, $08
	smpsDetune	$00
	dc.b	nA2, $08
	smpsDetune	$01
	dc.b	nBb2, $08, nRst, $08
	smpsDetune	$00
	dc.b	nEb3, $08, nRst, $08, nF3, $08, nEb3, $08
	dc.b	nD3, $08
	smpsPSGAlterVol	$08
	dc.b	nEb3, $04
	smpsDetune	$01
	dc.b	nBb2, $04
	smpsDetune	$00
	smpsPSGAlterVol	$FF
	dc.b	nEb3, $04
	smpsDetune	$01
	dc.b	nBb2, $04
	smpsDetune	$00
	smpsPSGAlterVol	$FF
	dc.b	nEb3, $04
	smpsDetune	$01
	dc.b	nBb2, $04
	smpsDetune	$00
	smpsPSGAlterVol	$FF
	dc.b	nEb3, $04
	smpsDetune	$01
	dc.b	nBb2, $04
	smpsDetune	$00
	smpsPSGAlterVol	$FF
	dc.b	nEb3, $04
	smpsDetune	$01
	dc.b	nBb2, $04
	smpsDetune	$00
	smpsPSGAlterVol	$FF
	dc.b	nEb3, $04
	smpsDetune	$01
	dc.b	nBb2, $04
	smpsDetune	$00
	smpsPSGAlterVol	$FF
	dc.b	nEb3, $04
	smpsDetune	$01
	dc.b	nBb2, $04
	smpsDetune	$00
	smpsPSGAlterVol	$FF
	dc.b	nEb3, $04
	smpsDetune	$01
	smpsPSGAlterVol	$FF
	dc.b	nBb2, $04
	smpsDetune	$00
	dc.b	nG3, $04, nEb3, $04, nG3, $04, nEb3, $04
	dc.b	nG3, $04, nEb3, $04, nG3, $04, nEb3, $04
	dc.b	nG3, $04, nEb3, $04, nG3, $04, nEb3, $04
	dc.b	nG3, $04, nEb3, $05, nG3, $04, nEb3, $04
	dc.b	nF3, $08, nEb3, $08, nF3, $08, nRst, $08
	dc.b	nEb3, $08, nRst, $08, nF3, $08, nRst, $08
	dc.b	nG3, $08, nA3, $08, nRst, $08, nBb3, $08
	dc.b	nRst, $08, nC4, $08, nBb3, $08, nA3, $08
	dc.b	nC4, $10, nRst, $10, nBb3, $10, nRst, $10
	dc.b	nA3, $10, nRst, $10, nFs3, $08, nG3, $08
	dc.b	nA3, $09, nRst, $08, nD3, $08, nEb3, $08
	dc.b	nRst, $08, nFs3, $08, nRst, $08, nG3, $08
	dc.b	nRst, $08, nC3, $04, nD3, $04, nEb3, $40
	dc.b	nD3, $08, nEb3, $08, nRst, $08, nFs3, $08
	dc.b	nRst, $08, nG3, $08, nRst, $08, nEb3, $04
	dc.b	nFs3, $04, nBb3, $20, nA3, $21, nD3, $08
	dc.b	nEb3, $08, nRst, $08, nFs3, $08, nRst, $08
	dc.b	nG3, $08, nRst, $08, nC3, $04, nD3, $04
	dc.b	nEb3, $40, nD3, $08, nEb3, $08, nRst, $08
	dc.b	nFs3, $08, nRst, $08, nG3, $08, nRst, $08
	dc.b	nEb3, $04, nFs3, $04, nBb3, $20, nA3, $21
	dc.b	nC3, $38, nRst, $08
	smpsDetune	$01
	dc.b	nBb2, $08
	smpsDetune	$00
	dc.b	nC3, $08, nD3, $08, nEb3, $08, nC4, $08
	dc.b	nRst, $08, nBb3, $08, nRst, $08, nA3, $10
	dc.b	nRst, $10, nG3, $08, nA3, $08, nBb3, $08
	dc.b	nA3, $04, nG3, $04, nFs3, $41, nG3, $18
	smpsDetune	$01
	dc.b	nEb2, $04
	smpsDetune	$00
	dc.b	nFs2, $04, nG2, $20, nBb3, $20, nC4, $20
	dc.b	nEb4, $10, nD4, $04, nEb4, $04, nD4, $08
	dc.b	nC4, $10, nBb3, $10, nA3, $10, nFs3, $08
	dc.b	nRst, $08, nG3, $08, nFs3, $08, nG3, $09
	dc.b	nRst, $08, nG3, $18
	smpsDetune	$01
	dc.b	nEb2, $04
	smpsDetune	$00
	dc.b	nFs2, $04, nG2, $20, nBb3, $20, nC4, $20
	dc.b	nEb4, $10, nD4, $04, nEb4, $04, nD4, $08
	dc.b	nC4, $10, nBb3, $10, nG3, $10, nFs3, $04
	dc.b	nG3, $04, nFs3, $08, nEb3, $10, nD3, $11
	dc.b	nG3, $18
	smpsDetune	$01
	dc.b	nEb2, $04
	smpsDetune	$00
	dc.b	nFs2, $04, nG2, $20, nBb3, $20, nC4, $20
	dc.b	nEb4, $10, nD4, $04, nEb4, $04, nD4, $08
	dc.b	nC4, $10, nBb3, $10, nA3, $10, nFs3, $08
	dc.b	nRst, $08, nG3, $08, nFs3, $08, nG3, $09
	dc.b	nRst, $08, nG3, $18
	smpsDetune	$01
	dc.b	nEb2, $04
	smpsDetune	$00
	dc.b	nFs2, $04, nG2, $20, nBb3, $20, nC4, $20
	dc.b	nEb4, $10, nD4, $04, nEb4, $04, nD4, $08
	dc.b	nC4, $10, nBb3, $10, nG3, $10, nFs3, $04
	dc.b	nG3, $04, nFs3, $08, nEb3, $11, nD3, $10
	dc.b	nEb3, $08, nD3, $08, nEb3, $08, nRst, $08
	dc.b	nC3, $08, nRst, $08
	smpsDetune	$01
	dc.b	nBb2, $08, nRst, $08
	smpsDetune	$00
	dc.b	nA2, $08
	smpsDetune	$01
	dc.b	nBb2, $08, nRst, $08
	smpsDetune	$00
	dc.b	nEb3, $08, nRst, $08, nF3, $08, nEb3, $08
	dc.b	nD3, $08
	smpsPSGAlterVol	$08
	dc.b	nEb3, $04
	smpsDetune	$01
	dc.b	nBb2, $04
	smpsDetune	$00
	smpsPSGAlterVol	$FF
	dc.b	nEb3, $04
	smpsDetune	$01
	dc.b	nBb2, $04
	smpsDetune	$00
	smpsPSGAlterVol	$FF
	dc.b	nEb3, $04
	smpsDetune	$01
	dc.b	nBb2, $04
	smpsDetune	$00
	smpsPSGAlterVol	$FF
	dc.b	nEb3, $04
	smpsDetune	$01
	dc.b	nBb2, $04
	smpsDetune	$00
	smpsPSGAlterVol	$FF
	dc.b	nEb3, $04
	smpsDetune	$01
	dc.b	nBb2, $04
	smpsDetune	$00
	smpsPSGAlterVol	$FF
	dc.b	nEb3, $04
	smpsDetune	$01
	dc.b	nBb2, $04
	smpsDetune	$00
	smpsPSGAlterVol	$FF
	dc.b	nEb3, $04
	smpsDetune	$01
	dc.b	nBb2, $04
	smpsDetune	$00
	smpsPSGAlterVol	$FF
	dc.b	nEb3, $04
	smpsDetune	$01
	smpsPSGAlterVol	$FF
	dc.b	nBb2, $04
	smpsDetune	$00
	dc.b	nG3, $04, nEb3, $04, nG3, $04, nEb3, $04
	dc.b	nG3, $04, nEb3, $04, nG3, $04, nEb3, $04
	dc.b	nG3, $04, nEb3, $04, nG3, $04, nEb3, $05
	dc.b	nG3, $04, nEb3, $04, nG3, $04, nEb3, $04
	dc.b	nF3, $08, nEb3, $08, nF3, $08, nRst, $08
	dc.b	nEb3, $08, nRst, $08, nF3, $08, nRst, $08
	dc.b	nG3, $08, nA3, $08, nRst, $08, nBb3, $08
	dc.b	nRst, $08, nC4, $08, nBb3, $08, nA3, $08
	dc.b	nC4, $10, nRst, $10, nBb3, $10, nRst, $10
	dc.b	nA3, $10, nRst, $10, nFs2, $08, nG2, $07, nRst, $13
	smpsJump	YellowDesert_PSG3
YellowDesert_FM1:
	smpsPan		panCenter, $00
	smpsSetvoice	$00
	smpsAlterVol	$0C
	dc.b	nD4, $08, nEb4, $08, nRst, $08, nFs4, $08
	dc.b	nRst, $08, nG4, $08, nRst, $08, nC4, $04
	dc.b	nD4, $04, nEb4, $40, nD4, $08, nEb4, $08
	dc.b	nRst, $08, nFs4, $08, nRst, $08, nG4, $08
	dc.b	nRst, $08, nEb4, $04, nFs4, $04, nBb4, $20
	dc.b	nA4, $21, nD4, $08, nEb4, $08, nRst, $08
	dc.b	nFs4, $08, nRst, $08, nG4, $08, nRst, $08
	dc.b	nC4, $04, nD4, $04, nEb4, $40, nD4, $08
	dc.b	nEb4, $08, nRst, $08, nFs4, $08, nRst, $08
	dc.b	nG4, $08, nRst, $08, nEb4, $04, nFs4, $04
	dc.b	nBb4, $20, nA4, $21, nC4, $38, nRst, $08
	dc.b	nBb3, $08, nC4, $08, nD4, $08, nEb4, $08
	dc.b	nC5, $08, nRst, $08, nBb4, $08, nRst, $08
	dc.b	nA4, $10, nRst, $10, nG4, $10, nRst, $08
	dc.b	nFs4, $04, nG4, $04, nFs4, $41
	smpsSetvoice	$03
	dc.b	nG4, $18, nEb3, $04, nFs3, $04, nG3, $20
	dc.b	nBb4, $20, nC5, $20, nEb5, $10, nD5, $04
	dc.b	nEb5, $04, nD5, $08, nC5, $10, nBb4, $10
	dc.b	nA4, $10, nFs4, $08, nRst, $08, nG4, $08
	dc.b	nFs4, $08, nG4, $11, nG4, $18, nEb3, $04
	dc.b	nFs3, $04, nG3, $20, nBb4, $20, nC5, $20
	dc.b	nEb5, $10, nD5, $04, nEb5, $04, nD5, $08
	dc.b	nC5, $10, nBb4, $10, nG4, $10, nFs4, $04
	dc.b	nG4, $04, nFs4, $08, nEb4, $10, nD4, $11
	dc.b	nG4, $18, nEb3, $04, nFs3, $04, nG3, $20
	dc.b	nBb4, $20, nC5, $20, nEb5, $10, nD5, $04
	dc.b	nEb5, $04, nD5, $08, nC5, $10, nBb4, $10
	dc.b	nA4, $10, nFs4, $08, nRst, $08, nG4, $08
	dc.b	nFs4, $08, nG4, $11, nG4, $18, nEb3, $04
	dc.b	nFs3, $04, nG3, $20, nBb4, $20, nC5, $20
	dc.b	nEb5, $10, nD5, $04, nEb5, $04, nD5, $08
	dc.b	nC5, $10, nBb4, $10, nG4, $10, nFs4, $04
	dc.b	nG4, $04, nFs4, $08, nEb4, $10, nD4, $11
	smpsSetvoice	$00
	dc.b	nEb4, $08, nD4, $08, nEb4, $08, nRst, $08
	dc.b	nC4, $08, nRst, $08, nBb3, $08, nRst, $08
	dc.b	nA3, $08, nBb3, $08, nRst, $08, nEb4, $08
	dc.b	nRst, $08, nF4, $08, nEb4, $08, nD4, $08
	smpsSetvoice	$03
	smpsAlterVol	$0D
	dc.b	nEb4, $04
	smpsAlterVol	$FF
	dc.b	nBb3, $04
	smpsAlterVol	$FF
	dc.b	nEb4, $04
	smpsAlterVol	$FF
	dc.b	nBb3, $04
	smpsAlterVol	$FF
	dc.b	nEb4, $04, nBb3, $04
	smpsAlterVol	$FF
	dc.b	nEb4, $04
	smpsAlterVol	$FF
	dc.b	nBb3, $04
	smpsAlterVol	$FF
	dc.b	nEb4, $04
	smpsAlterVol	$FF
	dc.b	nBb3, $04
	smpsAlterVol	$FF
	dc.b	nEb4, $04
	smpsAlterVol	$FF
	dc.b	nBb3, $04
	smpsAlterVol	$FF
	dc.b	nEb4, $04
	smpsAlterVol	$FF
	dc.b	nBb3, $04
	smpsAlterVol	$FF
	dc.b	nEb4, $04, nBb3, $04, nG4, $04, nEb4, $04
	dc.b	nG4, $04, nEb4, $04, nG4, $04, nEb4, $04
	dc.b	nG4, $04, nEb4, $04, nG4, $04, nEb4, $04
	dc.b	nG4, $04, nEb4, $04, nG4, $04, nEb4, $05
	dc.b	nG4, $04, nEb4, $04
	smpsSetvoice	$00
	dc.b	nF4, $08, nEb4, $08, nF4, $08, nRst, $08
	dc.b	nEb4, $08, nRst, $08, nF4, $08, nRst, $08
	dc.b	nG4, $08, nA4, $08, nRst, $08, nBb4, $08
	dc.b	nRst, $08, nC5, $08, nBb4, $08, nA4, $08
	dc.b	nC5, $10, nRst, $10, nBb4, $10, nRst, $10
	dc.b	nA4, $10, nRst, $10, nFs4, $08, nG4, $08
	dc.b	nA4, $09, nRst, $08
	smpsSetvoice	$03
	dc.b	nD5, $08, nEb5, $08, nRst, $08, nFs5, $08
	dc.b	nRst, $08, nG5, $08, nRst, $08, nC5, $04
	dc.b	nD5, $04, nEb5, $40, nD5, $08, nEb5, $08
	dc.b	nRst, $08, nFs5, $08, nRst, $08, nG5, $08
	dc.b	nRst, $08, nEb5, $04, nFs5, $04, nBb5, $20
	dc.b	nA5, $21, nD5, $08, nEb5, $08, nRst, $08
	dc.b	nFs5, $08, nRst, $08, nG5, $08, nRst, $08
	dc.b	nC5, $04, nD5, $04, nEb5, $40, nD5, $08
	dc.b	nEb5, $08, nRst, $08, nFs5, $08, nRst, $08
	dc.b	nG5, $08, nRst, $08, nEb5, $04, nFs5, $04
	dc.b	nBb5, $20, nA5, $21, nC5, $38, nRst, $08
	dc.b	nBb4, $08, nC5, $08, nD5, $08, nEb5, $08
	dc.b	nC6, $08, nRst, $08, nBb5, $08, nRst, $08
	dc.b	nA5, $10, nRst, $10, nG5, $08, nA5, $08
	dc.b	nBb5, $08, nA5, $04, nG5, $04, nFs5, $41
	smpsSetvoice	$00
	dc.b	nG5, $18, nEb4, $04, nFs4, $04, nG4, $20
	dc.b	nBb5, $20, nC6, $20, nEb6, $10, nD6, $04
	dc.b	nEb6, $04, nD6, $08, nC6, $10, nBb5, $10
	dc.b	nA5, $10, nFs5, $08, nRst, $08, nG5, $08
	dc.b	nFs5, $08, nG5, $11, nG5, $18, nEb4, $04
	dc.b	nFs4, $04, nG4, $20, nBb5, $20, nC6, $20
	dc.b	nEb6, $10, nD6, $04, nEb6, $04, nD6, $08
	dc.b	nC6, $10, nBb5, $10, nG5, $10, nFs5, $04
	dc.b	nG5, $04, nFs5, $08, nEb5, $10, nD5, $11
	dc.b	nG5, $18, nEb4, $04, nFs4, $04, nG4, $20
	dc.b	nBb5, $20, nC6, $20, nEb6, $10, nD6, $04
	dc.b	nEb6, $04, nD6, $08, nC6, $10, nBb5, $10
	dc.b	nA5, $10, nFs5, $08, nRst, $08, nG5, $08
	dc.b	nFs5, $08, nG5, $11, nG5, $18, nEb4, $04
	dc.b	nFs4, $04, nG4, $20, nBb5, $20, nC6, $20
	dc.b	nEb6, $10, nD6, $04, nEb6, $04, nD6, $08
	dc.b	nC6, $10, nBb5, $10, nG5, $10, nFs5, $04
	dc.b	nG5, $04, nFs5, $08, nEb5, $11, nD5, $10
	dc.b	nEb5, $08, nD5, $08, nEb5, $08, nRst, $08
	dc.b	nC5, $08, nRst, $08, nBb4, $08, nRst, $08
	dc.b	nA4, $08, nBb4, $08, nRst, $08, nEb5, $08
	dc.b	nRst, $08, nF5, $08, nEb5, $08, nD5, $08
	smpsSetvoice	$03
	smpsAlterVol	$0D
	dc.b	nEb5, $04
	smpsAlterVol	$FF
	dc.b	nBb4, $04
	smpsAlterVol	$FF
	dc.b	nEb5, $04
	smpsAlterVol	$FF
	dc.b	nBb4, $04
	smpsAlterVol	$FF
	dc.b	nEb5, $04, nBb4, $04
	smpsAlterVol	$FF
	dc.b	nEb5, $04
	smpsAlterVol	$FF
	dc.b	nBb4, $04
	smpsAlterVol	$FF
	dc.b	nEb5, $04
	smpsAlterVol	$FF
	dc.b	nBb4, $04
	smpsAlterVol	$FF
	dc.b	nEb5, $04
	smpsAlterVol	$FF
	dc.b	nBb4, $04
	smpsAlterVol	$FF
	dc.b	nEb5, $04
	smpsAlterVol	$FF
	dc.b	nBb4, $04
	smpsAlterVol	$FF
	dc.b	nEb5, $04, nBb4, $04, nG5, $04, nEb5, $04
	dc.b	nG5, $04, nEb5, $04, nG5, $04, nEb5, $04
	dc.b	nG5, $04, nEb5, $04, nG5, $04, nEb5, $04
	dc.b	nG5, $04, nEb5, $05, nG5, $04, nEb5, $04
	dc.b	nG5, $04, nEb5, $04
	smpsSetvoice	$00
	dc.b	nF5, $08, nEb5, $08, nF5, $08, nRst, $08
	dc.b	nEb5, $08, nRst, $08, nF5, $08, nRst, $08
	dc.b	nG5, $08, nA5, $08, nRst, $08, nBb5, $08
	dc.b	nRst, $08, nC6, $08, nBb5, $08, nA5, $08
	dc.b	nC6, $10, nRst, $10, nBb5, $10, nRst, $10
	dc.b	nA5, $10, nRst, $10, nFs4, $08, nG4, $08, nA4, $08, nRst, $0A
	smpsAlterVol	$F4
	smpsJump	YellowDesert_FM1
YellowDesert_FM2:
	smpsPan		panCenter, $00
	smpsSetvoice	$01
	smpsAlterVol	$0A
	dc.b	nG2, $28, nEb2, $10, nA1, $04, nBb1, $04
	dc.b	nC2, $40, nBb1, $28, nC2, $10, nD2, $04
	dc.b	nEb2, $04, nFs2, $20, nD2, $21, nG2, $28
	dc.b	nEb2, $10, nA1, $04, nBb1, $04, nC2, $40
	dc.b	nBb1, $28, nC2, $10, nD2, $04, nEb2, $04
	dc.b	nFs2, $20, nD2, $21, nA2, $20, nG2, $20
	dc.b	nFs2, $08, nEb2, $08, nBb1, $08, nC2, $08
	dc.b	nA2, $08, nRst, $08, nG2, $08, nRst, $08
	dc.b	nFs2, $10, nRst, $10, nEb2, $10, nRst, $10
	dc.b	nD2, $41, nD2, $38, nRst, $08, nD1, $20
	dc.b	nA1, $08, nRst, $08, nBb1, $08, nRst, $08
	dc.b	nC2, $40, nD2, $20, nEb2, $08, nD2, $08
	dc.b	nEb2, $11, nD2, $38, nRst, $08, nD1, $20
	dc.b	nA1, $08, nRst, $08, nBb1, $08, nRst, $08
	dc.b	nC2, $40, nBb1, $20, nA1, $21, nD2, $38
	dc.b	nRst, $08, nD1, $20, nA1, $08, nRst, $08
	dc.b	nBb1, $08, nRst, $08, nC2, $40, nD2, $20
	dc.b	nEb2, $08, nD2, $08, nEb2, $11, nD2, $38
	dc.b	nRst, $08, nD1, $20, nA1, $08, nRst, $08
	dc.b	nBb1, $08, nRst, $08, nC2, $40, nBb1, $20
	dc.b	nA1, $21, nG2, $08, nFs2, $08, nG2, $08
	dc.b	nRst, $08, nEb2, $08, nRst, $08, nD2, $08
	dc.b	nRst, $08, nCs2, $08, nD2, $08, nRst, $08
	dc.b	nG2, $08, nRst, $08, nA2, $08, nG2, $08
	dc.b	nFs2, $08, nRst, $7F, smpsNoAttack, $02, nA3, $08
	dc.b	nG3, $08, nA3, $08, nRst, $08, nG3, $08
	dc.b	nRst, $08, nA3, $08, nRst, $08, nBb3, $08
	dc.b	nC4, $08, nRst, $08, nD4, $08, nRst, $08
	dc.b	nEb4, $08, nD4, $08, nC4, $08, nA3, $10
	dc.b	nRst, $10, nG3, $10, nRst, $10, nFs3, $10
	dc.b	nRst, $10, nA3, $08, nBb3, $08, nC4, $09
	dc.b	nRst, $08
	smpsAlterVol	$06
	dc.b	nG3, $28, nEb3, $10, nA2, $04, nBb2, $04
	dc.b	nC3, $40, nBb2, $28, nC3, $10, nD3, $04
	dc.b	nEb3, $04, nFs3, $20, nD3, $21, nG3, $28
	dc.b	nEb3, $10, nA2, $04, nBb2, $04, nC3, $40
	dc.b	nBb2, $28, nC3, $10, nD3, $04, nEb3, $04
	dc.b	nFs3, $20, nD3, $21, nA3, $20, nG3, $20
	dc.b	nFs3, $08, nEb3, $08, nBb2, $08, nC3, $08
	dc.b	nA3, $08, nRst, $08, nG3, $08, nRst, $08
	dc.b	nFs3, $10, nRst, $10, nEb3, $10, nRst, $10
	dc.b	nD3, $41, nD3, $38, nRst, $08, nD2, $20
	dc.b	nA2, $08, nRst, $08, nBb2, $08, nRst, $08
	dc.b	nC3, $40, nD3, $20, nEb3, $08, nD3, $08
	dc.b	nEb3, $11, nD3, $38, nRst, $08, nD2, $20
	dc.b	nA2, $08, nRst, $08, nBb2, $08, nRst, $08
	dc.b	nC3, $40, nBb2, $20, nA2, $21, nD3, $38
	dc.b	nRst, $08, nD2, $20, nA2, $08, nRst, $08
	dc.b	nBb2, $08, nRst, $08, nC3, $40, nD3, $20
	dc.b	nEb3, $08, nD3, $08, nEb3, $11, nD3, $38
	dc.b	nRst, $08, nD2, $20, nA2, $08, nRst, $08
	dc.b	nBb2, $08, nRst, $08, nC3, $40, nBb2, $20
	dc.b	nA2, $21, nG3, $08, nFs3, $08, nG3, $08
	dc.b	nRst, $08, nEb3, $08, nRst, $08, nD3, $08
	dc.b	nRst, $08, nCs3, $08, nD3, $08, nRst, $08
	dc.b	nG3, $08, nRst, $08, nA3, $08, nG3, $08
	dc.b	nFs3, $08, nRst, $7F, smpsNoAttack, $02, nA3, $08
	dc.b	nG3, $08, nA3, $08, nRst, $08, nG3, $08
	dc.b	nRst, $08, nA3, $08, nRst, $08, nBb3, $08
	dc.b	nC4, $08, nRst, $08, nD4, $08, nRst, $08
	dc.b	nEb4, $08, nD4, $08, nC4, $08, nA3, $10
	dc.b	nRst, $10, nG3, $10, nRst, $10, nFs3, $10
	dc.b	nRst, $10, nA2, $08, nBb2, $08, nC3, $08, nRst, $0A
	smpsAlterVol	$F0
	smpsJump	YellowDesert_FM2
YellowDesert_FM3:
	smpsPan		panCenter, $00
	smpsSetvoice	$02
	smpsAlterVol	$0D
	dc.b	nG3, $08, nRst, $08, nG3, $08, nRst, $58
	dc.b	nD3, $08, nFs3, $08, nBb2, $08, nRst, $08
	dc.b	nBb2, $08, nRst, $48, nBb3, $10, nG3, $04
	dc.b	nFs3, $04, nF3, $04, nE3, $05, nG3, $08
	dc.b	nRst, $08, nG3, $08, nRst, $58, nD3, $08
	dc.b	nFs3, $08, nBb2, $08, nRst, $08, nBb2, $08
	dc.b	nRst, $48, nBb3, $10, nG3, $04, nFs3, $04
	dc.b	nF3, $04, nE3, $05, nC3, $08, nRst, $08
	dc.b	nC3, $08, nRst, $08, nD3, $08, nRst, $08
	dc.b	nD3, $08, nRst, $08, nEb3, $08, nRst, $08
	dc.b	nEb3, $08, nRst, $08, nF3, $08, nRst, $08
	dc.b	nF3, $08, nRst, $08, nD3, $08, nRst, $08
	dc.b	nD3, $08, nRst, $08, nEb3, $08, nRst, $08
	dc.b	nEb3, $08, nRst, $08, nFs3, $10, nG3, $08
	dc.b	nA3, $08, nC4, $10, nA3, $04, nAb3, $04
	dc.b	nG3, $04, nFs3, $05, nG3, $08, nRst, $08
	dc.b	nG3, $08, nRst, $58, nA2, $08, nBb2, $08
	dc.b	nC3, $08, nRst, $08, nC3, $08, nRst, $48
	dc.b	nD3, $08, nC3, $08, nD3, $11, nG3, $08
	dc.b	nRst, $08, nG3, $08, nRst, $58, nA2, $08
	dc.b	nBb2, $08, nC3, $08, nRst, $08, nC3, $08
	dc.b	nRst, $38, nD3, $10, nC3, $10, nA2, $11
	dc.b	nG3, $08, nRst, $08, nG3, $08, nRst, $58
	dc.b	nA2, $08, nBb2, $08, nC3, $08, nRst, $08
	dc.b	nC3, $08, nRst, $48, nD3, $08, nC3, $08
	dc.b	nD3, $11, nG3, $08, nRst, $08, nG3, $08
	dc.b	nRst, $58, nA2, $08, nBb2, $08, nC3, $08
	dc.b	nRst, $08, nC3, $08, nRst, $38, nD3, $10
	dc.b	nC3, $10, nA2, $11, nBb2, $08, nRst, $08
	dc.b	nBb2, $08, nRst, $08, nEb3, $10, nBb2, $08
	dc.b	nEb3, $20, nG3, $08, nFs3, $08, nEb3, $08
	dc.b	nD3, $08, nC3, $08
	smpsAlterVol	$06
	dc.b	nBb2, $10
	smpsAlterVol	$FE
	dc.b	nBb2, $10
	smpsAlterVol	$FE
	dc.b	nD3, $10
	smpsAlterVol	$FE
	dc.b	nEb3, $10, nFs3, $10, nG3, $10, nFs3, $10
	dc.b	nEb3, $11, nF3, $08, nRst, $08, nF3, $08
	dc.b	nRst, $08, nC3, $10, nEb3, $08, nF3, $20
	dc.b	nA3, $08, nBb3, $08, nA3, $08, nG3, $08
	dc.b	nF3, $08, nC3, $20, nBb2, $20, nA2, $20
	dc.b	nFs3, $08, nG3, $08, nA3, $11, nG3, $08
	dc.b	nRst, $08, nG3, $08, nRst, $58, nD3, $08
	dc.b	nFs3, $08, nBb2, $08, nRst, $08, nBb2, $08
	dc.b	nRst, $48, nBb3, $10, nG3, $04, nFs3, $05
	dc.b	nF3, $04, nE3, $04, nG3, $08, nRst, $08
	dc.b	nG3, $08, nRst, $58, nD3, $08, nFs3, $08
	dc.b	nBb2, $08, nRst, $08, nBb2, $08, nRst, $48
	dc.b	nBb3, $10, nG3, $04, nFs3, $05, nF3, $04
	dc.b	nE3, $04, nC3, $08, nRst, $08, nC3, $08
	dc.b	nRst, $08, nD3, $08, nRst, $08, nD3, $08
	dc.b	nRst, $08, nEb3, $08, nRst, $08, nEb3, $08
	dc.b	nRst, $08, nF3, $08, nRst, $08, nF3, $08
	dc.b	nRst, $08, nD3, $08, nRst, $08, nD3, $08
	dc.b	nRst, $08, nEb3, $08, nRst, $08, nEb3, $08
	dc.b	nRst, $08, nFs3, $10, nG3, $08, nA3, $08
	dc.b	nC4, $10, nA3, $05, nAb3, $04, nG3, $04
	dc.b	nFs3, $04, nG3, $08, nRst, $08, nG3, $08
	dc.b	nRst, $58, nA2, $08, nBb2, $08, nC3, $08
	dc.b	nRst, $08, nC3, $08, nRst, $48, nD3, $08
	dc.b	nC3, $08, nD3, $11, nG3, $08, nRst, $08
	dc.b	nG3, $08, nRst, $58, nA2, $08, nBb2, $08
	dc.b	nC3, $08, nRst, $08, nC3, $08, nRst, $38
	dc.b	nD3, $10, nC3, $10, nA2, $11, nG3, $08
	dc.b	nRst, $08, nG3, $08, nRst, $58, nA2, $08
	dc.b	nBb2, $08, nC3, $08, nRst, $08, nC3, $08
	dc.b	nRst, $48, nD3, $08, nC3, $08, nD3, $11
	dc.b	nG3, $08, nRst, $08, nG3, $08, nRst, $58
	dc.b	nA2, $08, nBb2, $08, nC3, $08, nRst, $08
	dc.b	nC3, $08, nRst, $38, nD3, $10, nC3, $11
	dc.b	nA2, $10, nBb2, $08, nRst, $08, nBb2, $08
	dc.b	nRst, $08, nEb3, $10, nBb2, $08, nEb3, $20
	dc.b	nG3, $08, nFs3, $08, nEb3, $08, nD3, $08
	dc.b	nC3, $08
	smpsAlterVol	$06
	dc.b	nBb2, $10
	smpsAlterVol	$FE
	dc.b	nBb2, $10
	smpsAlterVol	$FE
	dc.b	nD3, $10
	smpsAlterVol	$FE
	dc.b	nEb3, $10, nFs3, $10, nG3, $10, nFs3, $11
	dc.b	nEb3, $10, nF3, $08, nRst, $08, nF3, $08
	dc.b	nRst, $08, nC3, $10, nEb3, $08, nF3, $20
	dc.b	nA3, $08, nBb3, $08, nA3, $08, nG3, $08
	dc.b	nF3, $08, nC3, $20, nBb2, $20, nA2, $20
	dc.b	nFs3, $08, nG3, $08, nA3, $08, nRst, $0A
	smpsAlterVol	$F3
	smpsJump	YellowDesert_FM3
YellowDesert_FM4:
	smpsPan		panCenter, $00
	dc.b	nRst, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F
	dc.b	smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $51
	smpsSetvoice	$04
	smpsAlterVol	$09
	dc.b	nC2, $08, nE2, $08, nC2, $08, nE2, $10
	dc.b	nE2, $50, nE2, $10, nC2, $08, nC2, $08
	dc.b	nG2, $10, nG2, $59, nC2, $08, nE2, $08
	dc.b	nC2, $08, nE2, $10, nE2, $50, nE2, $10
	dc.b	nC2, $08, nC2, $08, nE2, $08, nC2, $08
	dc.b	nE2, $08, nC2, $51, nC2, $08, nE2, $08
	dc.b	nC2, $08, nE2, $10, nE2, $50, nE2, $10
	dc.b	nC2, $08, nC2, $08, nG2, $04, nAb2, $04
	dc.b	nG2, $04, nAb2, $04, nG2, $08, nG2, $51
	dc.b	nC2, $08, nE2, $08, nC2, $08, nE2, $10
	dc.b	nE2, $50, nE2, $10, nC2, $08, nC2, $08
	dc.b	nG2, $04, nFs2, $04, nF2, $04, nE2, $04
	dc.b	nEb2, $04, nD2, $04, nCs2, $05, nC2, $04
	dc.b	nRst, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $64
	dc.b	nG2, $08, nE2, $08, nG2, $09, nE2, $08
	smpsSetvoice	$05
	smpsAlterVol	$07
	dc.b	nG3, $40, nEb3, $40, nD3, $40, nFs3, $41
	dc.b	nG3, $40, nEb3, $40, nD3, $40, nFs3, $41
	dc.b	nEb3, $40, nD3, $40, nC3, $40, nFs3, $41
	dc.b	nRst, $48
	smpsSetvoice	$04
	smpsAlterVol	$F9
	dc.b	nC2, $08, nE2, $08, nC2, $08, nE2, $10
	dc.b	nE2, $48, nG2, $08, nE2, $10, nC2, $08
	dc.b	nC2, $08, nG2, $04, nAb2, $04, nG2, $04
	dc.b	nAb2, $04, nG2, $09, nG2, $30, nG2, $08
	dc.b	nE2, $10, nE2, $08, nC2, $08, nE2, $60
	dc.b	nE2, $08, nC2, $08, nC2, $08, nE2, $08
	dc.b	nG2, $08, nAb2, $10, nG2, $04, nAb2, $04
	dc.b	nG2, $05, nAb2, $04, nG2, $04, nAb2, $04
	dc.b	nRst, $48, nC2, $08, nE2, $08, nC2, $08
	dc.b	nE2, $10, nE2, $48, nG2, $08, nE2, $10
	dc.b	nC2, $08, nC2, $08, nG2, $04, nAb2, $04
	dc.b	nG2, $04, nAb2, $04, nG2, $09, nG2, $30
	dc.b	nG2, $08, nE2, $10, nE2, $08, nC2, $08
	dc.b	nE2, $60, nE2, $08, nC2, $08, nC2, $08
	dc.b	nE2, $08, nG2, $08, nAb2, $10, nG2, $04
	dc.b	nAb2, $05, nG2, $04, nAb2, $04, nG2, $04
	dc.b	nAb2, $04, nRst, $30, nG2, $08, nG2, $08
	dc.b	nC2, $10, nE2, $08, nC2, $08, nG2, $08
	dc.b	nAb2, $08, nG2, $08, nAb2, $08
	smpsSetvoice	$05
	smpsAlterVol	$07
	dc.b	nEb5, $08, nD5, $08, nEb5, $08, nRst, $08
	dc.b	nC5, $08, nRst, $08, nBb4, $08, nRst, $08
	dc.b	nA4, $08, nBb4, $08, nRst, $08, nEb5, $08
	dc.b	nRst, $08, nF5, $09, nEb5, $08, nD5, $08
	smpsSetvoice	$04
	smpsAlterVol	$FF
	dc.b	nG2, $10, nC2, $10, nE2, $08, nC2, $08
	dc.b	nE2, $08, nG2, $08, nAb2, $08, nG2, $08
	dc.b	nE2, $08, nRst, $7F, smpsNoAttack, $2B
	smpsAlterVol	$F1
	smpsJump	YellowDesert_FM4
YellowDesert_FM5:
	smpsPan		panCenter, $00
	dc.b	nRst, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F
	dc.b	smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F
	dc.b	smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F
	dc.b	smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $16
	smpsSetvoice	$05
	smpsAlterVol	$10
	dc.b	nEb5, $08, nD5, $08, nEb5, $08, nRst, $08
	dc.b	nC5, $08, nRst, $08, nBb4, $08, nRst, $08
	dc.b	nA4, $08, nBb4, $08, nRst, $08, nEb5, $08
	dc.b	nRst, $08, nF5, $08, nEb5, $09, nD5, $08
	dc.b	nRst, $7F, smpsNoAttack, $7F, smpsNoAttack, $03, nD3, $40
	dc.b	nC3, $40, nBb2, $40, nD3, $41, nD3, $40
	dc.b	nC3, $40, nBb2, $40, nD3, $41, nC3, $40
	dc.b	nBb2, $40, nA2, $40, nD3, $41, nRst, $7F
	dc.b	smpsNoAttack, $7F, smpsNoAttack, $03, nD3, $04, nG3, $04
	dc.b	nD3, $04, nG3, $04, nD3, $04, nG3, $04
	dc.b	nD3, $04, nG3, $04, nRst, $20, nBb2, $04
	dc.b	nD3, $04, nBb2, $04, nD3, $04, nBb2, $04
	dc.b	nD3, $04, nBb2, $04, nD3, $04, nRst, $20
	dc.b	nD3, $04, nF3, $04, nD3, $04, nF3, $04
	dc.b	nD3, $04, nF3, $04, nD3, $04, nF3, $04
	dc.b	nRst, $20, nC3, $04, nEb3, $04, nC3, $04
	dc.b	nEb3, $04, nC3, $04, nEb3, $04, nC3, $04
	dc.b	nEb3, $04, nRst, $21, nD3, $04, nG3, $04
	dc.b	nD3, $04, nG3, $04, nD3, $04, nG3, $04
	dc.b	nD3, $04, nG3, $04, nD3, $04, nG3, $04
	dc.b	nD3, $04, nG3, $04, nD3, $04, nG3, $04
	dc.b	nD3, $04, nG3, $04, nBb2, $04, nD3, $04
	dc.b	nBb2, $04, nD3, $04, nBb2, $04, nD3, $04
	dc.b	nBb2, $04, nD3, $04, nBb2, $04, nD3, $04
	dc.b	nBb2, $04, nD3, $04, nBb2, $04, nD3, $04
	dc.b	nBb2, $04, nD3, $04, nD3, $04, nF3, $04
	dc.b	nD3, $04, nF3, $04, nD3, $04, nF3, $04
	dc.b	nD3, $04, nF3, $04, nD3, $04, nF3, $04
	dc.b	nD3, $04, nF3, $04, nD3, $04, nF3, $04
	dc.b	nD3, $04, nF3, $04, nD3, $04, nFs3, $04
	dc.b	nD3, $04, nFs3, $04, nD3, $04, nFs3, $04
	dc.b	nD3, $04, nFs3, $04, nD3, $04, nFs3, $04
	dc.b	nD3, $04, nFs3, $04, nD3, $05, nFs3, $04
	dc.b	nD3, $04, nFs3, $04, nD3, $04, nG3, $04
	dc.b	nD3, $04, nG3, $04, nD3, $04, nG3, $04
	dc.b	nD3, $04, nG3, $04, nD3, $04, nG3, $04
	dc.b	nD3, $04, nG3, $04, nD3, $04, nG3, $04
	dc.b	nD3, $04, nG3, $04, nBb2, $04, nD3, $04
	dc.b	nBb2, $04, nD3, $04, nBb2, $04, nD3, $04
	dc.b	nBb2, $04, nD3, $04, nBb2, $04, nD3, $04
	dc.b	nBb2, $04, nD3, $04, nBb2, $04, nD3, $04
	dc.b	nBb2, $04, nD3, $04, nD3, $04, nF3, $04
	dc.b	nD3, $04, nF3, $04, nD3, $04, nF3, $04
	dc.b	nD3, $04, nF3, $04, nD3, $04, nF3, $04
	dc.b	nD3, $04, nF3, $04, nD3, $04, nF3, $04
	dc.b	nD3, $04, nF3, $04, nC3, $04, nEb3, $04
	dc.b	nC3, $04, nEb3, $04, nC3, $04, nEb3, $04
	dc.b	nC3, $04, nEb3, $04, nC3, $04, nEb3, $04
	dc.b	nC3, $04, nEb3, $05, nC3, $04, nEb3, $04
	dc.b	nC3, $04, nEb3, $04, nEb3, $04, nG3, $04
	dc.b	nEb3, $04, nG3, $04, nEb3, $04, nG3, $04
	dc.b	nEb3, $04, nG3, $04, nEb3, $04, nG3, $04
	dc.b	nEb3, $04, nG3, $04, nEb3, $04, nG3, $04
	dc.b	nEb3, $04, nG3, $04, nBb2, $04, nD3, $04
	dc.b	nBb2, $04, nD3, $04, nBb2, $04, nD3, $04
	dc.b	nBb2, $04, nD3, $04, nBb2, $04, nD3, $04
	dc.b	nBb2, $04, nD3, $04, nBb2, $04, nD3, $04
	dc.b	nBb2, $04, nD3, $04, nD3, $04, nF3, $04
	dc.b	nD3, $04, nF3, $04, nD3, $04, nF3, $04
	dc.b	nD3, $04, nF3, $04, nD3, $04, nF3, $04
	dc.b	nD3, $04, nF3, $04, nD3, $04, nF3, $04
	dc.b	nD3, $04, nF3, $04, nEb3, $04, nG3, $04
	dc.b	nEb3, $04, nG3, $04, nEb3, $04, nG3, $04
	dc.b	nEb3, $04, nG3, $04, nEb3, $04, nG3, $04
	dc.b	nEb3, $04, nG3, $05, nEb3, $04, nG3, $04
	dc.b	nEb3, $04, nG3, $04, nF3, $04, nA3, $04
	dc.b	nF3, $04, nA3, $04, nF3, $04, nA3, $04
	dc.b	nF3, $04, nA3, $04, nF3, $04, nA3, $04
	dc.b	nF3, $04, nA3, $04, nF3, $04, nA3, $04
	dc.b	nF3, $04, nA3, $04, nD3, $04, nF3, $04
	dc.b	nD3, $04, nF3, $04, nD3, $04, nF3, $04
	dc.b	nD3, $04, nF3, $04, nD3, $04, nF3, $04
	dc.b	nD3, $04, nF3, $04, nD3, $04, nF3, $04
	dc.b	nD3, $04, nF3, $04, nRst, $7F, smpsNoAttack, $03
	smpsAlterVol	$F0
	smpsJump	YellowDesert_FM5
YellowDesert_PSG1:
	smpsPSGvoice	$00
	dc.b	nRst, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F
	dc.b	smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F
	dc.b	smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F
	dc.b	smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F
	dc.b	smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $1B
	smpsPSGAlterVol	$03
	dc.b	nG2, $40
	smpsDetune	$01
	dc.b	nEb2, $40
	smpsDetune	$00
	dc.b	nD2, $40, nFs2, $41, nG2, $40
	smpsDetune	$01
	dc.b	nEb2, $40
	smpsDetune	$00
	dc.b	nD2, $40, nFs2, $41
	smpsDetune	$01
	dc.b	nEb2, $40
	smpsDetune	$00
	dc.b	nD2, $40
	smpsDetune	$01
	dc.b	nC2, $40
	smpsDetune	$00
	dc.b	nFs2, $41, nRst, $7F, smpsNoAttack, $7F, smpsNoAttack, $03
	dc.b	nG3, $20, nRst, $20, nD3, $20, nRst, $20
	dc.b	nF3, $20, nRst, $20, nEb3, $20, nRst, $21
	dc.b	nG3, $40, nD3, $40, nF3, $40, nFs3, $41
	dc.b	nG3, $40, nD3, $40, nF3, $40, nEb3, $3D
	dc.b	nRst, $04, nG2, $40, nD2, $40, nF2, $40
	dc.b	nG2, $3D, nRst, $04, nA2, $40, nF2, $40
	dc.b	nRst, $7F, smpsNoAttack, $03
	smpsPSGAlterVol	$FD
	smpsJump	YellowDesert_PSG1
YellowDesert_PSG2:
	smpsPSGvoice	$00
	dc.b	nRst, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F
	dc.b	smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F
	dc.b	smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F
	dc.b	smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $7F
	dc.b	smpsNoAttack, $7F, smpsNoAttack, $7F, smpsNoAttack, $1B
	smpsPSGAlterVol	$05
	dc.b	nG3, $28, nEb3, $10, nA2, $04
	smpsDetune	$01
	dc.b	nBb2, $04
	smpsDetune	$00
	dc.b	nC3, $40
	smpsDetune	$01
	dc.b	nBb2, $28
	smpsDetune	$00
	dc.b	nC3, $10, nD3, $04, nEb3, $04, nFs3, $20
	dc.b	nD3, $21, nG3, $28, nEb3, $10, nA2, $04
	smpsDetune	$01
	dc.b	nBb2, $04
	smpsDetune	$00
	dc.b	nC3, $40
	smpsDetune	$01
	dc.b	nBb2, $28
	smpsDetune	$00
	dc.b	nC3, $10, nD3, $04, nEb3, $04, nFs3, $20
	dc.b	nD3, $21, nA3, $20, nG3, $20, nFs3, $08
	dc.b	nEb3, $08
	smpsDetune	$01
	dc.b	nBb2, $08
	smpsDetune	$00
	dc.b	nC3, $08, nA3, $08, nRst, $08, nG3, $08
	dc.b	nRst, $08, nFs3, $10, nRst, $10, nEb3, $10
	dc.b	nRst, $10, nD3, $41, nRst, $7F, smpsNoAttack, $7F
	dc.b	smpsNoAttack, $03, nD3, $38, nRst, $08, nD2, $20
	dc.b	nA2, $08, nRst, $08
	smpsDetune	$01
	dc.b	nBb2, $08, nRst, $08
	smpsDetune	$00
	dc.b	nC3, $40
	smpsDetune	$01
	dc.b	nBb2, $20
	smpsDetune	$00
	dc.b	nA2, $21, nD2, $38, nRst, $08
	smpsDetune	$01
	dc.b	nD1, $20, nA1, $08, nRst, $08, nBb1, $08
	dc.b	nRst, $08, nC2, $40
	smpsDetune	$00
	dc.b	nD2, $20
	smpsDetune	$01
	dc.b	nEb2, $08
	smpsDetune	$00
	dc.b	nD2, $08
	smpsDetune	$01
	dc.b	nEb2, $11
	smpsDetune	$00
	dc.b	nD3, $38, nRst, $08, nD2, $20, nA2, $08
	dc.b	nRst, $08
	smpsDetune	$01
	dc.b	nBb2, $08, nRst, $08
	smpsDetune	$00
	dc.b	nC3, $40
	smpsDetune	$01
	dc.b	nBb2, $20
	smpsDetune	$00
	dc.b	nA2, $21, nG3, $08, nFs3, $08, nG3, $08
	dc.b	nRst, $08, nEb3, $08, nRst, $08, nD3, $08
	dc.b	nRst, $08
	smpsDetune	$01
	dc.b	nCs3, $08
	smpsDetune	$00
	dc.b	nD3, $08, nRst, $08, nG3, $08, nRst, $08
	dc.b	nA3, $08, nG3, $08, nFs3, $08, nRst, $7F
	dc.b	smpsNoAttack, $02, nA2, $08, nG2, $08, nA2, $08
	dc.b	nRst, $08, nG2, $08, nRst, $08, nA2, $08
	dc.b	nRst, $08
	smpsDetune	$01
	dc.b	nBb2, $08
	smpsDetune	$00
	dc.b	nC3, $08, nRst, $08, nD3, $08, nRst, $08
	dc.b	nEb3, $08, nD3, $08, nC3, $08, nA2, $10
	dc.b	nRst, $10, nG2, $10, nRst, $10, nFs2, $10
	dc.b	nRst, $10
	smpsDetune	$01
	dc.b	nA1, $08, nBb1, $07, nRst, $13
	smpsDetune	$00
	smpsPSGAlterVol	$FB
	smpsJump	YellowDesert_PSG2
YellowDesert_DAC1:
	dc.b	dKickS3, $10, dKickS3, $10, dSnareS3, $20, dKickS3, $18
	dc.b	dKickS3, $08, dSnareS3, $20, dKickS3, $10, dKickS3, $10
	dc.b	dSnareS3, $21, dKickS3, $18, dKickS3, $08, dSnareS3, $10
	dc.b	dBassHeySnare_S3, $10, dKickS3, $10, dKickS3, $10, dSnareS3, $20
	dc.b	dKickS3, $18, dKickS3, $08, dSnareS3, $20, dKickS3, $10
	dc.b	dKickS3, $10, dSnareS3, $21, dKickS3, $18, dKickS3, $08
	dc.b	dSnareS3, $10, dBassHeySnare_S3, $10, dKickS3, $10, dKickS3, $10
	dc.b	dSnareS3, $20, dKickS3, $18, dKickS3, $08, dSnareS3, $20
	dc.b	dKickS3, $10, dKickS3, $10, dSnareS3, $21, dKickS3, $18
	dc.b	dKickS3, $08, dSnareS3, $08, dSnareS3, $08, dBassHeySnare_S3, $08
	dc.b	dSnareS3, $08, dKickS3, $10, dKickS3, $10, dSnareS3, $60
	dc.b	dKickS3, $10, dKickS3, $10, dSnareS3, $41, dSnareS3, $08
	dc.b	dSnareS3, $08, dSnareS3, $10, dKickS3, $10, dKickS3, $10
	dc.b	dSnareS3, $38, dKickS3, $08, dSnareS3, $20, dKickS3, $10
	dc.b	dKickS3, $10, dSnareS3, $39, dKickS3, $08, dSnareS3, $08
	dc.b	dSnareS3, $08, dSnareS3, $08, dSnareS3, $08, dKickS3, $10
	dc.b	dKickS3, $10, dSnareS3, $60, dKickS3, $10, dKickS3, $10
	dc.b	dSnareS3, $41, dSnareS3, $08, dSnareS3, $08, dSnareS3, $10
	dc.b	dKickS3, $10, dKickS3, $10, dSnareS3, $38, dKickS3, $08
	dc.b	dSnareS3, $20, dKickS3, $10, dKickS3, $10, dSnareS3, $21
	dc.b	dKickS3, $10, dSnareS3, $08, dSnareS3, $08, dSnareS3, $20
	dc.b	dKickS3, $20, dSnareS3, $20, dKickS3, $18, dKickS3, $08
	dc.b	dSnareS3, $20, dKickS3, $20, dSnareS3, $21, dKickS3, $18
	dc.b	dKickS3, $08, dSnareS3, $20, dKickS3, $20, dSnareS3, $20
	dc.b	dKickS3, $18, dKickS3, $08, dSnareS3, $18, dSnareS3, $08
	dc.b	dSnareS3, $20, dSnareS3, $21, dSnareS3, $18, dKickS3, $28
	dc.b	dKickS3, $10, dKickS3, $10, dSnareS3, $20, dKickS3, $18
	dc.b	dKickS3, $08, dSnareS3, $20, dKickS3, $10, dKickS3, $10
	dc.b	dSnareS3, $08, dKickS3, $11, dKickS3, $10, dKickS3, $08
	dc.b	dKickS3, $10, dSnareS3, $10, dBassHeySnare_S3, $10, dKickS3, $10
	dc.b	dKickS3, $10, dSnareS3, $20, dKickS3, $18, dKickS3, $08
	dc.b	dSnareS3, $20, dKickS3, $10, dKickS3, $10, dSnareS3, $08
	dc.b	dKickS3, $11, dKickS3, $10, dKickS3, $08, dKickS3, $10
	dc.b	dSnareS3, $10, dBassHeySnare_S3, $10, dKickS3, $10, dKickS3, $10
	dc.b	dSnareS3, $20, dKickS3, $18, dKickS3, $08, dSnareS3, $08
	dc.b	dKickS3, $18, dKickS3, $10, dKickS3, $10, dSnareS3, $08
	dc.b	dKickS3, $11, dKickS3, $08, dKickS3, $18, dKickS3, $08
	dc.b	dSnareS3, $08, dSnareS3, $08, dSnareS3, $08, dSnareS3, $08
	dc.b	dKickS3, $10, dKickS3, $10, dSnareS3, $60, dKickS3, $10
	dc.b	dKickS3, $10, dSnareS3, $41, dSnareS3, $08, dSnareS3, $08
	dc.b	dSnareS3, $10, dKickS3, $10, dKickS3, $10, dSnareS3, $38
	dc.b	dKickS3, $08, dSnareS3, $20, dKickS3, $10, dKickS3, $10
	dc.b	dSnareS3, $21, dKickS3, $10, dSnareS3, $08, dSnareS3, $08
	dc.b	dSnareS3, $20, dKickS3, $10, dKickS3, $10, dSnareS3, $18
	dc.b	dKickS3, $10, dKickS3, $08, dSnareS3, $08, dKickS3, $08
	dc.b	dKickS3, $10, dSnareS3, $10, dKickS3, $10, dKickS3, $10
	dc.b	dSnareS3, $08, dKickS3, $11, dSnareS3, $08, dKickS3, $10
	dc.b	dSnareS3, $10, dSnareS3, $08, dSnareS3, $08, dSnareS3, $10
	dc.b	dKickS3, $10, dKickS3, $10, dSnareS3, $38, dKickS3, $08
	dc.b	dSnareS3, $20, dKickS3, $10, dKickS3, $10, dSnareS3, $21
	dc.b	dKickS3, $10, dSnareS3, $08, dSnareS3, $08, dSnareS3, $20
	dc.b	dKickS3, $20, dSnareS3, $18, dKickS3, $08, dKickS3, $10
	dc.b	dKickS3, $08, dKickS3, $08, dSnareS3, $10, dSnareS3, $10
	dc.b	dKickS3, $20, dSnareS3, $09, dKickS3, $10, dKickS3, $18
	dc.b	dKickS3, $10, dSnareS3, $20, dKickS3, $10, dKickS3, $10
	dc.b	dSnareS3, $08, dKickS3, $10, dKickS3, $08, dKickS3, $08
	dc.b	dSnareS3, $08, dKickS3, $10, dSnareS3, $08, dKickS3, $08
	dc.b	dSnareS3, $08, dSnareS3, $08, dSnareS3, $18, dKickS3, $08
	dc.b	dSnareS3, $15, dKickS3, $04, dKickS3, $04, dKickS3, $04
	dc.b	dSnareS3, $10, dKickS3, $10, dSnareS3, $08, dSnareS3, $08
	dc.b	dSnareS3, $08, dSnareS3, $09
	smpsJump	YellowDesert_DAC1
YellowDesert_Patches:
	smpsVcAlgorithm	$03
	smpsVcFeedback	$00
	smpsVcDetune	$07, $01, $02, $06
	smpsVcCoarseFreq	$01, $03, $03, $02
	smpsVcRateScale	$00, $01, $00, $00
	smpsVcAttackRate	$1F, $1F, $1F, $1F
	smpsVcAmpMod	$00, $00, $00, $00
	smpsVcDecayRate1	$06, $06, $06, $09
	smpsVcDecayLevel	$02, $02, $02, $01
	smpsVcDecayRate2	$00, $00, $00, $00
	smpsVcReleaseRate	$0F, $0F, $0F, $0F
	smpsVcUnusedBits	$00
	smpsVcTotalLevel	$00, $23, $20, $10
	smpsVcAlgorithm	$02
	smpsVcFeedback	$07
	smpsVcDetune	$00, $00, $00, $00
	smpsVcCoarseFreq	$02, $02, $04, $02
	smpsVcRateScale	$01, $02, $02, $02
	smpsVcAttackRate	$13, $0D, $0E, $0E
	smpsVcAmpMod	$00, $00, $00, $00
	smpsVcDecayRate1	$0D, $0E, $0B, $0E
	smpsVcDecayLevel	$00, $01, $0F, $01
	smpsVcDecayRate2	$00, $00, $00, $01
	smpsVcReleaseRate	$0A, $03, $0A, $03
	smpsVcUnusedBits	$00
	smpsVcTotalLevel	$00, $29, $19, $19
	smpsVcAlgorithm	$02
	smpsVcFeedback	$07
	smpsVcDetune	$06, $05, $07, $06
	smpsVcCoarseFreq	$00, $00, $00, $09
	smpsVcRateScale	$00, $00, $00, $00
	smpsVcAttackRate	$18, $1A, $18, $1C
	smpsVcAmpMod	$00, $00, $00, $00
	smpsVcDecayRate1	$09, $02, $0C, $10
	smpsVcDecayLevel	$00, $00, $05, $0F
	smpsVcDecayRate2	$03, $06, $06, $08
	smpsVcReleaseRate	$06, $06, $06, $09
	smpsVcUnusedBits	$00
	smpsVcTotalLevel	$00, $14, $15, $28
	; Patch $03 — lead, from the final VGM (YM2612 channel 1, algorithm 6).
	; Arguments are this driver's order: op1 is YM op4, op4 is YM op1.
	smpsVcAlgorithm	$06
	smpsVcFeedback	$00
	smpsVcUnusedBits	$00
	smpsVcDetune	$07, $01, $02, $06
	smpsVcCoarseFreq	$01, $03, $03, $02
	smpsVcRateScale	$00, $01, $00, $00
	smpsVcAttackRate	$0E, $0D, $0D, $0D
	smpsVcAmpMod	$00, $00, $00, $00
	smpsVcDecayRate1	$06, $06, $06, $09
	smpsVcDecayRate2	$00, $00, $00, $00
	smpsVcDecayLevel	$02, $02, $02, $01
	smpsVcReleaseRate	$0F, $0F, $0F, $0F
	smpsVcTotalLevel	$00, $19, $16, $10
	smpsVcAlgorithm	$06
	smpsVcFeedback	$06
	smpsVcDetune	$03, $07, $00, $00
	smpsVcCoarseFreq	$03, $02, $00, $01
	smpsVcRateScale	$00, $00, $02, $02
	smpsVcAttackRate	$12, $17, $1C, $1C
	smpsVcAmpMod	$00, $00, $00, $00
	smpsVcDecayRate1	$12, $12, $14, $0F
	smpsVcDecayLevel	$0F, $0F, $0F, $0F
	smpsVcDecayRate2	$0A, $0A, $00, $00
	smpsVcReleaseRate	$0F, $0F, $0F, $0F
	smpsVcUnusedBits	$00
	smpsVcTotalLevel	$00, $00, $00, $05
	smpsVcAlgorithm	$04
	smpsVcFeedback	$00
	smpsVcDetune	$03, $03, $00, $07
	smpsVcCoarseFreq	$02, $02, $02, $02
	smpsVcRateScale	$00, $00, $00, $00
	smpsVcAttackRate	$12, $12, $12, $12
	smpsVcAmpMod	$00, $00, $00, $00
	smpsVcDecayRate1	$00, $00, $00, $00
	smpsVcDecayLevel	$00, $00, $00, $00
	smpsVcDecayRate2	$00, $00, $00, $00
	smpsVcReleaseRate	$06, $06, $06, $06
	smpsVcUnusedBits	$00
	smpsVcTotalLevel	$00, $23, $00, $23
