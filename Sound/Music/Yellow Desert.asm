; Yellow Desert. Sound test $3F. PSG is transcribed from the final VGM:
; PSG3 is the only PSG line until 38.6 s. PSG1 and PSG2 stay silent
; until then, so they do not double the lead. Drums are dKickS3/dSnareS3
; so the S3K kit is the default and the S2/S1P kits can remap them.
; Lead patch $03 is the final VGM voice. PSG3 is tone channel 3
; from that VGM. Operators are swapped into Clone Driver order
; (smpsVc op1 is written to YM op4) so the registers match the VGM.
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
	dc.b	nA3, $10, nRst, $10, nFs2, $08, nG2, $07
	smpsJump	YellowDesert_PSG3
YellowDesert_FM1:
	smpsSetvoice	$00
	smpsAlterVol	$0C
	smpsPan		panCenter, $00
	dc.b nD4, $08, nEb4, nRst, nFs4, nRst, nG4, nRst
	dc.b nC4, $04, nD4, nEb4, $40, nD4, $08, nEb4
	dc.b nRst, nFs4, nRst, nG4, nRst, nEb4, $04, nFs4
	dc.b nBb4, $20, nA4, nD4, $08, nEb4, nRst, nFs4
	dc.b nRst, nG4, nRst, nC4, $04, nD4, nEb4, $40
	dc.b nD4, $08, nEb4, nRst, nFs4, nRst, nG4, nRst
	dc.b nEb4, $04, nFs4, nBb4, $20, nA4, nC4, $38
	dc.b nRst, $08, nBb3, nC4, nD4, nEb4, nC5, nRst
	dc.b nBb4, nRst, nA4, $10, nRst, nG4, nRst, $08
	dc.b nFs4, $04, nG4, nFs4, $40
	smpsSetvoice	$03
	dc.b nG4, $18, nEb3, $04, nFs3, nG3, $20, nBb4
	dc.b nC5, nEb5, $10, nD5, $04, nEb5, nD5, $08
	dc.b nC5, $10, nBb4, nA4, nFs4, $08, nRst, nG4
	dc.b nFs4, nG4, $10, nG4, $18, nEb3, $04, nFs3
	dc.b nG3, $20, nBb4, nC5, nEb5, $10, nD5, $04
	dc.b nEb5, nD5, $08, nC5, $10, nBb4, nG4, nFs4
	dc.b $04, nG4, nFs4, $08, nEb4, $10, nD4, nG4
	dc.b $18, nEb3, $04, nFs3, nG3, $20, nBb4, nC5
	dc.b nEb5, $10, nD5, $04, nEb5, nD5, $08, nC5
	dc.b $10, nBb4, nA4, nFs4, $08, nRst, nG4, nFs4
	dc.b nG4, $10, nG4, $18, nEb3, $04, nFs3, nG3
	dc.b $20, nBb4, nC5, nEb5, $10, nD5, $04, nEb5
	dc.b nD5, $08, nC5, $10, nBb4, nG4, nFs4, $04
	dc.b nG4, nFs4, $08, nEb4, $10, nD4
	smpsSetvoice	$00
	dc.b nEb4, $08, nD4, nEb4, nRst, nC4, nRst, nBb3
	dc.b nRst, nA3, nBb3, nRst, nEb4, nRst, nF4, nEb4
	dc.b nD4
	smpsSetvoice	$03
	smpsAlterVol	$0D
	dc.b nEb4, $04
	smpsAlterVol	$FF
	dc.b nBb3
	smpsAlterVol	$FF
	dc.b nEb4
	smpsAlterVol	$FF
	dc.b nBb3
	smpsAlterVol	$FF
	dc.b nEb4, nBb3
	smpsAlterVol	$FF
	dc.b nEb4
	smpsAlterVol	$FF
	dc.b nBb3
	smpsAlterVol	$FF
	dc.b nEb4
	smpsAlterVol	$FF
	dc.b nBb3
	smpsAlterVol	$FF
	dc.b nEb4
	smpsAlterVol	$FF
	dc.b nBb3
	smpsAlterVol	$FF
	dc.b nEb4
	smpsAlterVol	$FF
	dc.b nBb3
	smpsAlterVol	$FF
	dc.b nEb4, nBb3, nG4, nEb4, nG4, nEb4, nG4, nEb4
	dc.b nG4, nEb4, nG4, nEb4, nG4, nEb4, nG4, nEb4
	dc.b nG4, nEb4
	smpsSetvoice	$00
	dc.b nF4, $08, nEb4, nF4, nRst, nEb4, nRst, nF4
	dc.b nRst, nG4, nA4, nRst, nBb4, nRst, nC5, nBb4
	dc.b nA4, nC5, $10, nRst, nBb4, nRst, nA4, nRst
	dc.b nFs4, $08, nG4, nA4, nRst
	smpsSetvoice	$03
	dc.b nD5, nEb5, nRst, nFs5, nRst, nG5, nRst, nC5
	dc.b $04, nD5, nEb5, $40, nD5, $08, nEb5, nRst
	dc.b nFs5, nRst, nG5, nRst, nEb5, $04, nFs5, nBb5
	dc.b $20, nA5, nD5, $08, nEb5, nRst, nFs5, nRst
	dc.b nG5, nRst, nC5, $04, nD5, nEb5, $40, nD5
	dc.b $08, nEb5, nRst, nFs5, nRst, nG5, nRst, nEb5
	dc.b $04, nFs5, nBb5, $20, nA5, nC5, $38, nRst
	dc.b $08, nBb4, nC5, nD5, nEb5, nC6, nRst, nBb5
	dc.b nRst, nA5, $10, nRst, nG5, $08, nA5, nBb5
	dc.b nA5, $04, nG5, nFs5, $40
	smpsSetvoice	$00
	dc.b nG5, $18, nEb4, $04, nFs4, nG4, $20, nBb5
	dc.b nC6, nEb6, $10, nD6, $04, nEb6, nD6, $08
	dc.b nC6, $10, nBb5, nA5, nFs5, $08, nRst, nG5
	dc.b nFs5, nG5, $10, nG5, $18, nEb4, $04, nFs4
	dc.b nG4, $20, nBb5, nC6, nEb6, $10, nD6, $04
	dc.b nEb6, nD6, $08, nC6, $10, nBb5, nG5, nFs5
	dc.b $04, nG5, nFs5, $08, nEb5, $10, nD5, nG5
	dc.b $18, nEb4, $04, nFs4, nG4, $20, nBb5, nC6
	dc.b nEb6, $10, nD6, $04, nEb6, nD6, $08, nC6
	dc.b $10, nBb5, nA5, nFs5, $08, nRst, nG5, nFs5
	dc.b nG5, $10, nG5, $18, nEb4, $04, nFs4, nG4
	dc.b $20, nBb5, nC6, nEb6, $10, nD6, $04, nEb6
	dc.b nD6, $08, nC6, $10, nBb5, nG5, nFs5, $04
	dc.b nG5, nFs5, $08, nEb5, $10, nD5, nEb5, $08
	dc.b nD5, nEb5, nRst, nC5, nRst, nBb4, nRst, nA4
	dc.b nBb4, nRst, nEb5, nRst, nF5, nEb5, nD5
	smpsSetvoice	$03
	smpsAlterVol	$0D
	dc.b nEb5, $04
	smpsAlterVol	$FF
	dc.b nBb4
	smpsAlterVol	$FF
	dc.b nEb5
	smpsAlterVol	$FF
	dc.b nBb4
	smpsAlterVol	$FF
	dc.b nEb5, nBb4
	smpsAlterVol	$FF
	dc.b nEb5
	smpsAlterVol	$FF
	dc.b nBb4
	smpsAlterVol	$FF
	dc.b nEb5
	smpsAlterVol	$FF
	dc.b nBb4
	smpsAlterVol	$FF
	dc.b nEb5
	smpsAlterVol	$FF
	dc.b nBb4
	smpsAlterVol	$FF
	dc.b nEb5
	smpsAlterVol	$FF
	dc.b nBb4
	smpsAlterVol	$FF
	dc.b nEb5, nBb4, nG5, nEb5, nG5, nEb5, nG5, nEb5
	dc.b nG5, nEb5, nG5, nEb5, nG5, nEb5, nG5, nEb5
	dc.b nG5, nEb5
	smpsSetvoice	$00
	dc.b nF5, $08, nEb5, nF5, nRst, nEb5, nRst, nF5
	dc.b nRst, nG5, nA5, nRst, nBb5, nRst, nC6, nBb5
	dc.b nA5, nC6, $10, nRst, nBb5, nRst, nA5, nRst
	dc.b nFs4, $08, nG4, nA4, nRst
	smpsAlterVol	$F4
	smpsPan		panCenter, $00
	smpsJump	YellowDesert_FM1
YellowDesert_FM2:
	smpsSetvoice	$01
	smpsAlterVol	$0A
	smpsPan		panCenter, $00
	dc.b nG2, $28, nEb2, $10, nA1, $04, nBb1, nC2
	dc.b $40, nBb1, $28, nC2, $10, nD2, $04, nEb2
	dc.b nFs2, $20, nD2, nG2, $28, nEb2, $10, nA1
	dc.b $04, nBb1, nC2, $40, nBb1, $28, nC2, $10
	dc.b nD2, $04, nEb2, nFs2, $20, nD2, nA2, nG2
	dc.b nFs2, $08, nEb2, nBb1, nC2, nA2, nRst, nG2
	dc.b nRst, nFs2, $10, nRst, nEb2, nRst, nD2, $40
	dc.b nD2, $38, nRst, $08, nD1, $20, nA1, $08
	dc.b nRst, nBb1, nRst, nC2, $40, nD2, $20, nEb2
	dc.b $08, nD2, nEb2, $10, nD2, $38, nRst, $08
	dc.b nD1, $20, nA1, $08, nRst, nBb1, nRst, nC2
	dc.b $40, nBb1, $20, nA1, nD2, $38, nRst, $08
	dc.b nD1, $20, nA1, $08, nRst, nBb1, nRst, nC2
	dc.b $40, nD2, $20, nEb2, $08, nD2, nEb2, $10
	dc.b nD2, $38, nRst, $08, nD1, $20, nA1, $08
	dc.b nRst, nBb1, nRst, nC2, $40, nBb1, $20, nA1
	dc.b nG2, $08, nFs2, nG2, nRst, nEb2, nRst, nD2
	dc.b nRst, nCs2, nD2, nRst, nG2, nRst, nA2, nG2
	dc.b nFs2, nRst, $7F, $01, nA3, $08, nG3, nA3
	dc.b nRst, nG3, nRst, nA3, nRst, nBb3, nC4, nRst
	dc.b nD4, nRst, nEb4, nD4, nC4, nA3, $10, nRst
	dc.b nG3, nRst, nFs3, nRst, nA3, $08, nBb3, nC4
	dc.b nRst
	smpsAlterVol	$06
	dc.b nG3, $28, nEb3, $10, nA2, $04, nBb2, nC3
	dc.b $40, nBb2, $28, nC3, $10, nD3, $04, nEb3
	dc.b nFs3, $20, nD3, nG3, $28, nEb3, $10, nA2
	dc.b $04, nBb2, nC3, $40, nBb2, $28, nC3, $10
	dc.b nD3, $04, nEb3, nFs3, $20, nD3, nA3, nG3
	dc.b nFs3, $08, nEb3, nBb2, nC3, nA3, nRst, nG3
	dc.b nRst, nFs3, $10, nRst, nEb3, nRst, nD3, $40
	dc.b nD3, $38, nRst, $08, nD2, $20, nA2, $08
	dc.b nRst, nBb2, nRst, nC3, $40, nD3, $20, nEb3
	dc.b $08, nD3, nEb3, $10, nD3, $38, nRst, $08
	dc.b nD2, $20, nA2, $08, nRst, nBb2, nRst, nC3
	dc.b $40, nBb2, $20, nA2, nD3, $38, nRst, $08
	dc.b nD2, $20, nA2, $08, nRst, nBb2, nRst, nC3
	dc.b $40, nD3, $20, nEb3, $08, nD3, nEb3, $10
	dc.b nD3, $38, nRst, $08, nD2, $20, nA2, $08
	dc.b nRst, nBb2, nRst, nC3, $40, nBb2, $20, nA2
	dc.b nG3, $08, nFs3, nG3, nRst, nEb3, nRst, nD3
	dc.b nRst, nCs3, nD3, nRst, nG3, nRst, nA3, nG3
	dc.b nFs3, nRst, $7F, $01, nA3, $08, nG3, nA3
	dc.b nRst, nG3, nRst, nA3, nRst, nBb3, nC4, nRst
	dc.b nD4, nRst, nEb4, nD4, nC4, nA3, $10, nRst
	dc.b nG3, nRst, nFs3, nRst, nA2, $08, nBb2, nC3
	dc.b nRst
	smpsSetvoice	$00
	smpsAlterVol	$F0
	smpsPan		panCenter, $00
	smpsJump	YellowDesert_FM2
YellowDesert_FM3:
	smpsSetvoice	$02
	smpsAlterVol	$0D
	smpsPan		panCenter, $00
	dc.b nG3, $08, nRst, nG3, nRst, $58, nD3, $08
	dc.b nFs3, nBb2, nRst, nBb2, nRst, $48, nBb3, $10
	dc.b nG3, $04, nFs3, nF3, nE3, nG3, $08, nRst
	dc.b nG3, nRst, $58, nD3, $08, nFs3, nBb2, nRst
	dc.b nBb2, nRst, $48, nBb3, $10, nG3, $04, nFs3
	dc.b nF3, nE3, nC3, $08, nRst, nC3, nRst, nD3
	dc.b nRst, nD3, nRst, nEb3, nRst, nEb3, nRst, nF3
	dc.b nRst, nF3, nRst, nD3, nRst, nD3, nRst, nEb3
	dc.b nRst, nEb3, nRst, nFs3, $10, nG3, $08, nA3
	dc.b nC4, $10, nA3, $04, nAb3, nG3, nFs3, nG3
	dc.b $08, nRst, nG3, nRst, $58, nA2, $08, nBb2
	dc.b nC3, nRst, nC3, nRst, $48, nD3, $08, nC3
	dc.b nD3, $10, nG3, $08, nRst, nG3, nRst, $58
	dc.b nA2, $08, nBb2, nC3, nRst, nC3, nRst, $38
	dc.b nD3, $10, nC3, nA2, nG3, $08, nRst, nG3
	dc.b nRst, $58, nA2, $08, nBb2, nC3, nRst, nC3
	dc.b nRst, $48, nD3, $08, nC3, nD3, $10, nG3
	dc.b $08, nRst, nG3, nRst, $58, nA2, $08, nBb2
	dc.b nC3, nRst, nC3, nRst, $38, nD3, $10, nC3
	dc.b nA2, nBb2, $08, nRst, nBb2, nRst, nEb3, $10
	dc.b nBb2, $08, nEb3, $20, nG3, $08, nFs3, nEb3
	dc.b nD3, nC3
	smpsAlterVol	$06
	dc.b nBb2, $10
	smpsAlterVol	$FE
	dc.b nBb2
	smpsAlterVol	$FE
	dc.b nD3
	smpsAlterVol	$FE
	dc.b nEb3, nFs3, nG3, nFs3, nEb3, nF3, $08, nRst
	dc.b nF3, nRst, nC3, $10, nEb3, $08, nF3, $20
	dc.b nA3, $08, nBb3, nA3, nG3, nF3, nC3, $20
	dc.b nBb2, nA2, nFs3, $08, nG3, nA3, $10, nG3
	dc.b $08, nRst, nG3, nRst, $58, nD3, $08, nFs3
	dc.b nBb2, nRst, nBb2, nRst, $48, nBb3, $10, nG3
	dc.b $04, nFs3, nF3, nE3, nG3, $08, nRst, nG3
	dc.b nRst, $58, nD3, $08, nFs3, nBb2, nRst, nBb2
	dc.b nRst, $48, nBb3, $10, nG3, $04, nFs3, nF3
	dc.b nE3, nC3, $08, nRst, nC3, nRst, nD3, nRst
	dc.b nD3, nRst, nEb3, nRst, nEb3, nRst, nF3, nRst
	dc.b nF3, nRst, nD3, nRst, nD3, nRst, nEb3, nRst
	dc.b nEb3, nRst, nFs3, $10, nG3, $08, nA3, nC4
	dc.b $10, nA3, $04, nAb3, nG3, nFs3, nG3, $08
	dc.b nRst, nG3, nRst, $58, nA2, $08, nBb2, nC3
	dc.b nRst, nC3, nRst, $48, nD3, $08, nC3, nD3
	dc.b $10, nG3, $08, nRst, nG3, nRst, $58, nA2
	dc.b $08, nBb2, nC3, nRst, nC3, nRst, $38, nD3
	dc.b $10, nC3, nA2, nG3, $08, nRst, nG3, nRst
	dc.b $58, nA2, $08, nBb2, nC3, nRst, nC3, nRst
	dc.b $48, nD3, $08, nC3, nD3, $10, nG3, $08
	dc.b nRst, nG3, nRst, $58, nA2, $08, nBb2, nC3
	dc.b nRst, nC3, nRst, $38, nD3, $10, nC3, nA2
	dc.b nBb2, $08, nRst, nBb2, nRst, nEb3, $10, nBb2
	dc.b $08, nEb3, $20, nG3, $08, nFs3, nEb3, nD3
	dc.b nC3
	smpsAlterVol	$06
	dc.b nBb2, $10
	smpsAlterVol	$FE
	dc.b nBb2
	smpsAlterVol	$FE
	dc.b nD3
	smpsAlterVol	$FE
	dc.b nEb3, nFs3, nG3, nFs3, nEb3, nF3, $08, nRst
	dc.b nF3, nRst, nC3, $10, nEb3, $08, nF3, $20
	dc.b nA3, $08, nBb3, nA3, nG3, nF3, nC3, $20
	dc.b nBb2, nA2, nFs3, $08, nG3, nA3, $10
	smpsSetvoice	$00
	smpsAlterVol	$F3
	smpsPan		panCenter, $00
	smpsJump	YellowDesert_FM3
YellowDesert_FM4:
	smpsPan		panCenter, $00
	dc.b nRst, $7F, nRst, $7F, nRst, $7F, nRst, $7F
	dc.b nRst, $7F, nRst, $7F, nRst, $4E
	smpsSetvoice	$04
	smpsAlterVol	$09
	dc.b nC2, $08, nE2, nC2, nE2, $10, nE2, $50
	dc.b nE2, $10, nC2, $08, nC2, nG2, $10, nG2
	dc.b $58, nC2, $08, nE2, nC2, nE2, $10, nE2
	dc.b $50, nE2, $10, nC2, $08, nC2, nE2, nC2
	dc.b nE2, nC2, $50, nC2, $08, nE2, nC2, nE2
	dc.b $10, nE2, $50, nE2, $10, nC2, $08, nC2
	dc.b nG2, $04, nAb2, nG2, nAb2, nG2, $08, nG2
	dc.b $50, nC2, $08, nE2, nC2, nE2, $10, nE2
	dc.b $50, nE2, $10, nC2, $08, nC2, nG2, $04
	dc.b nFs2, nF2, nE2, nEb2, nD2, nCs2, nC2, nRst
	dc.b $7F, $01
	smpsSetvoice	$05
	smpsAlterVol	$07
	dc.b nEb5, $08, nD5, nEb5, nRst, nC5, nRst, nBb4
	dc.b nRst, nA4, nBb4, nRst, nEb5, nRst, nF5, nEb5
	dc.b nD5, nRst, $7F, nRst, $61
	smpsSetvoice	$04
	smpsAlterVol	$F9
	dc.b nG2, $08, nE2, nG2, nE2
	smpsSetvoice	$05
	smpsAlterVol	$07
	dc.b nG3, $40, nEb3, nD3, nFs3, nG3, nEb3, nD3
	dc.b nFs3, nEb3, nD3, nC3, nFs3, nRst, $48
	smpsSetvoice	$04
	smpsAlterVol	$F9
	dc.b nC2, $08, nE2, nC2, nE2, $10, nE2, $48
	dc.b nG2, $08, nE2, $10, nC2, $08, nC2, nG2
	dc.b $04, nAb2, nG2, nAb2, nG2, $08, nG2, $30
	dc.b nG2, $08, nE2, $10, nE2, $08, nC2, nE2
	dc.b $60, nE2, $08, nC2, nC2, nE2, nG2, nAb2
	dc.b $10, nG2, $04, nAb2, nG2, nAb2, nG2, nAb2
	dc.b nRst, $48, nC2, $08, nE2, nC2, nE2, $10
	dc.b nE2, $48, nG2, $08, nE2, $10, nC2, $08
	dc.b nC2, nG2, $04, nAb2, nG2, nAb2, nG2, $08
	dc.b nG2, $30, nG2, $08, nE2, $10, nE2, $08
	dc.b nC2, nE2, $60, nE2, $08, nC2, nC2, nE2
	dc.b nG2, nAb2, $10, nG2, $04, nAb2, nG2, nAb2
	dc.b nG2, nAb2, nRst, $30, nG2, $08, nG2, nC2
	dc.b $10, nE2, $08, nC2, nG2, nAb2, nG2, nAb2
	smpsSetvoice	$05
	smpsAlterVol	$07
	dc.b nEb5, nD5, nEb5, nRst, nC5, nRst, nBb4, nRst
	dc.b nA4, nBb4, nRst, nEb5, nRst, nF5, nEb5, nD5
	smpsSetvoice	$04
	smpsAlterVol	$FF
	dc.b nG2, $10, nC2, nE2, $08, nC2, nE2, nG2
	dc.b nAb2, nG2, nE2, nC2, $7F, smpsNoAttack, $29
	smpsSetvoice	$00
	smpsAlterVol	$F1
	smpsPan		panCenter, $00
	smpsJump	YellowDesert_FM4
YellowDesert_FM5:
	smpsPan		panCenter, $00
	dc.b nRst, $7F, nRst, $7F, nRst, $7F, nRst, $7F
	dc.b nRst, $7F, nRst, $7F, nRst, $7F, nRst, $7F
	dc.b nRst, $7F, nRst, $7F, nRst, $7F, nRst, $7F
	dc.b nRst, $7F, nRst, $7F, nRst, $7F, nRst, $7F
	dc.b nRst, $7F, nRst, $7F, nRst, $12
	smpsSetvoice	$05
	smpsAlterVol	$10
	dc.b nD3, $40, nC3, nBb2, nD3, nD3, nC3, nBb2
	dc.b nD3, nC3, nBb2, nA2, nD3, nRst, $7F, nRst
	dc.b $7F, $02, nD3, $04, nG3, nD3, nG3, nD3
	dc.b nG3, nD3, nG3, nRst, $20, nBb2, $04, nD3
	dc.b nBb2, nD3, nBb2, nD3, nBb2, nD3, nRst, $20
	dc.b nD3, $04, nF3, nD3, nF3, nD3, nF3, nD3
	dc.b nF3, nRst, $20, nC3, $04, nEb3, nC3, nEb3
	dc.b nC3, nEb3, nC3, nEb3, nRst, $20, nD3, $04
	dc.b nG3, nD3, nG3, nD3, nG3, nD3, nG3, nD3
	dc.b nG3, nD3, nG3, nD3, nG3, nD3, nG3, nBb2
	dc.b nD3, nBb2, nD3, nBb2, nD3, nBb2, nD3, nBb2
	dc.b nD3, nBb2, nD3, nBb2, nD3, nBb2, nD3, nD3
	dc.b nF3, nD3, nF3, nD3, nF3, nD3, nF3, nD3
	dc.b nF3, nD3, nF3, nD3, nF3, nD3, nF3, nD3
	dc.b nFs3, nD3, nFs3, nD3, nFs3, nD3, nFs3, nD3
	dc.b nFs3, nD3, nFs3, nD3, nFs3, nD3, nFs3, nD3
	dc.b nG3, nD3, nG3, nD3, nG3, nD3, nG3, nD3
	dc.b nG3, nD3, nG3, nD3, nG3, nD3, nG3, nBb2
	dc.b nD3, nBb2, nD3, nBb2, nD3, nBb2, nD3, nBb2
	dc.b nD3, nBb2, nD3, nBb2, nD3, nBb2, nD3, nD3
	dc.b nF3, nD3, nF3, nD3, nF3, nD3, nF3, nD3
	dc.b nF3, nD3, nF3, nD3, nF3, nD3, nF3, nC3
	dc.b nEb3, nC3, nEb3, nC3, nEb3, nC3, nEb3, nC3
	dc.b nEb3, nC3, nEb3, nC3, nEb3, nC3, nEb3, nEb3
	dc.b nG3, nEb3, nG3, nEb3, nG3, nEb3, nG3, nEb3
	dc.b nG3, nEb3, nG3, nEb3, nG3, nEb3, nG3, nBb2
	dc.b nD3, nBb2, nD3, nBb2, nD3, nBb2, nD3, nBb2
	dc.b nD3, nBb2, nD3, nBb2, nD3, nBb2, nD3, nD3
	dc.b nF3, nD3, nF3, nD3, nF3, nD3, nF3, nD3
	dc.b nF3, nD3, nF3, nD3, nF3, nD3, nF3, nEb3
	dc.b nG3, nEb3, nG3, nEb3, nG3, nEb3, nG3, nEb3
	dc.b nG3, nEb3, nG3, nEb3, nG3, nEb3, nG3, nF3
	dc.b nA3, nF3, nA3, nF3, nA3, nF3, nA3, nF3
	dc.b nA3, nF3, nA3, nF3, nA3, nF3, nA3, nD3
	dc.b nF3, nD3, nF3, nD3, nF3, nD3, nF3, nD3
	dc.b nF3, nD3, nF3, nD3, nF3, nD3, nF3, nRst
	dc.b $7F, nRst, $01
	smpsSetvoice	$00
	smpsAlterVol	$F0
	smpsPan		panCenter, $00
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
	dc.b	nRst, $6F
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
	dc.b	nA1, $08, nBb1, $07
	smpsDetune	$00
	smpsPSGAlterVol	$FB
	smpsJump	YellowDesert_PSG2
YellowDesert_DAC1:
	dc.b dKickS3, $10, dKickS3, dSnareS3, $20, dKickS3, $18, dKickS3
	dc.b $08, dSnareS3, $20, dKickS3, $10, dKickS3, dSnareS3, $20
	dc.b dKickS3, $18, dKickS3, $08, dSnareS3, $10, dSnareS3, dKickS3
	dc.b dKickS3, dSnareS3, $20, dKickS3, $18, dKickS3, $08, dSnareS3
	dc.b $20, dKickS3, $10, dKickS3, dSnareS3, $20, dKickS3, $18
	dc.b dKickS3, $08, dSnareS3, $10, dSnareS3, dKickS3, dKickS3, dSnareS3
	dc.b $20, dKickS3, $18, dKickS3, $08, dSnareS3, $20, dKickS3
	dc.b $10, dKickS3, dSnareS3, $20, dKickS3, $18, dKickS3, $08
	dc.b dSnareS3, dSnareS3, dSnareS3, dSnareS3, dKickS3, $10, dKickS3, dSnareS3
	dc.b $60, dKickS3, $10, dKickS3, dSnareS3, $40, dSnareS3, $08
	dc.b dSnareS3, dSnareS3, $10, dKickS3, dKickS3, dSnareS3, $38, dKickS3
	dc.b $08, dSnareS3, $20, dKickS3, $10, dKickS3, dSnareS3, $38
	dc.b dKickS3, $08, dSnareS3, dSnareS3, dSnareS3, dSnareS3, dKickS3, $10
	dc.b dKickS3, dSnareS3, $60, dKickS3, $10, dKickS3, dSnareS3, $40
	dc.b dSnareS3, $08, dSnareS3, dSnareS3, $10, dKickS3, dKickS3, dSnareS3
	dc.b $38, dKickS3, $08, dSnareS3, $20, dKickS3, $10, dKickS3
	dc.b dSnareS3, $20, dKickS3, $10, dSnareS3, $08, dSnareS3, dSnareS3
	dc.b $20, dKickS3, dSnareS3, dKickS3, $18, dKickS3, $08, dSnareS3
	dc.b $20, dKickS3, dSnareS3, dKickS3, $18, dKickS3, $08, dSnareS3
	dc.b $20, dKickS3, dSnareS3, dKickS3, $18, dKickS3, $08, dSnareS3
	dc.b $18, dSnareS3, $08, dSnareS3, $20, dSnareS3, dSnareS3, $18
	dc.b dKickS3, $28, dKickS3, $10, dKickS3, dSnareS3, $20, dKickS3
	dc.b $18, dKickS3, $08, dSnareS3, $20, dKickS3, $10, dKickS3
	dc.b dSnareS3, $08, dKickS3, $10, dKickS3, dKickS3, $08, dKickS3
	dc.b $10, dSnareS3, dSnareS3, dKickS3, dKickS3, dSnareS3, $20, dKickS3
	dc.b $18, dKickS3, $08, dSnareS3, $20, dKickS3, $10, dKickS3
	dc.b dSnareS3, $08, dKickS3, $10, dKickS3, dKickS3, $08, dKickS3
	dc.b $10, dSnareS3, dSnareS3, dKickS3, dKickS3, dSnareS3, $20, dKickS3
	dc.b $18, dKickS3, $08, dSnareS3, dKickS3, $18, dKickS3, $10
	dc.b dKickS3, dSnareS3, $08, dKickS3, $10, dKickS3, $08, dKickS3
	dc.b $18, dKickS3, $08, dSnareS3, dSnareS3, dSnareS3, dSnareS3, dKickS3
	dc.b $10, dKickS3, dSnareS3, $60, dKickS3, $10, dKickS3, dSnareS3
	dc.b $40, dSnareS3, $08, dSnareS3, dSnareS3, $10, dKickS3, dKickS3
	dc.b dSnareS3, $38, dKickS3, $08, dSnareS3, $20, dKickS3, $10
	dc.b dKickS3, dSnareS3, $20, dKickS3, $10, dSnareS3, $08, dSnareS3
	dc.b dSnareS3, $20, dKickS3, $10, dKickS3, dSnareS3, $18, dKickS3
	dc.b $10, dKickS3, $08, dSnareS3, dKickS3, dKickS3, $10, dSnareS3
	dc.b dKickS3, dKickS3, dSnareS3, $08, dKickS3, $10, dSnareS3, $08
	dc.b dKickS3, $10, dSnareS3, dSnareS3, $08, dSnareS3, dSnareS3, $10
	dc.b dKickS3, dKickS3, dSnareS3, $38, dKickS3, $08, dSnareS3, $20
	dc.b dKickS3, $10, dKickS3, dSnareS3, $20, dKickS3, $10, dSnareS3
	dc.b $08, dSnareS3, dSnareS3, $20, dKickS3, dSnareS3, $18, dKickS3
	dc.b $08, dKickS3, $10, dKickS3, $08, dKickS3, dSnareS3, $10
	dc.b dSnareS3, dKickS3, $20, dSnareS3, $08, dKickS3, $10, dKickS3
	dc.b $18, dKickS3, $10, dSnareS3, $20, dKickS3, $10, dKickS3
	dc.b dSnareS3, $08, dKickS3, $10, dKickS3, $08, dKickS3, dSnareS3
	dc.b dKickS3, $10, dSnareS3, $08, dKickS3, dSnareS3, dSnareS3, dSnareS3
	dc.b $18, dKickS3, $08, dSnareS3, $14, dKickS3, $04, dKickS3
	dc.b dKickS3, dSnareS3, $10, dKickS3, dSnareS3, $08, dSnareS3, dSnareS3
	dc.b dSnareS3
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
