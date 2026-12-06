; ---------------------------------------------------------------------------
; UVB voice pointer tables
; SetVoice indexes these with the voice id (longword each), so Proto slots
; can share Retail/Main data without song remaps or duplicate 25-byte records.
; Bank order: 0=Retail, 1=1103, 2=Origins
; ---------------------------------------------------------------------------

UniVoicePtrs_Retail:
	dc.l	UniVoiceBank+0
	dc.l	UniVoiceBank+25
	dc.l	UniVoiceBank+50
	dc.l	UniVoiceBank+75
	dc.l	UniVoiceBank+100
	dc.l	UniVoiceBank+125
	dc.l	UniVoiceBank+150
	dc.l	UniVoiceBank+175
	dc.l	UniVoiceBank+200
	dc.l	UniVoiceBank+225
	dc.l	UniVoiceBank+250
	dc.l	UniVoiceBank+275
	dc.l	UniVoiceBank+300
	dc.l	UniVoiceBank+325
	dc.l	UniVoiceBank+350
	dc.l	UniVoiceBank+375
	dc.l	UniVoiceBank+400
	dc.l	UniVoiceBank+425
	dc.l	UniVoiceBank+450
	dc.l	UniVoiceBank+475
	dc.l	UniVoiceBank+500
	dc.l	UniVoiceBank+525
	dc.l	UniVoiceBank+550
	dc.l	UniVoiceBank+575
	dc.l	UniVoiceBank+600
	dc.l	UniVoiceBank+625
	dc.l	UniVoiceBank+650
	dc.l	UniVoiceBank+675
	dc.l	UniVoiceBank+700
	dc.l	UniVoiceBank+725
	dc.l	UniVoiceBank+750
	dc.l	UniVoiceBank+775
	dc.l	UniVoiceBank+800
	dc.l	UniVoiceBank+825
	dc.l	UniVoiceBank+850

UniVoicePtrs_1103:
	dc.l	UniVoiceBank+0
	dc.l	UniVoiceBank+25
	dc.l	UniVoiceBank+50
	dc.l	UniVoice1103_03
	dc.l	UniVoiceBank+100
	dc.l	UniVoiceBank+125
	dc.l	UniVoice1103_06
	dc.l	UniVoiceBank+175
	dc.l	UniVoiceBank+200
	dc.l	UniVoiceBank+225
	dc.l	UniVoice1103_0A
	dc.l	UniVoiceBank+275
	dc.l	UniVoiceBank+300
	dc.l	UniVoiceBank+325
	dc.l	UniVoice1103_0E
	dc.l	UniVoiceBank+375
	dc.l	UniVoiceBank+400
	dc.l	UniVoiceBank+425
	dc.l	UniVoiceBank+450
	dc.l	UniVoiceBank+475
	dc.l	UniVoiceBank+500
	dc.l	UniVoiceBank+525
	dc.l	UniVoiceBank+550
	dc.l	UniVoiceBank+575
	dc.l	UniVoiceBank+600
	dc.l	UniVoiceBank+625
	dc.l	UniVoiceBank+650
	dc.l	UniVoice1103_1B
	dc.l	UniVoiceBank+700
	dc.l	UniVoiceBank+725
	dc.l	UniVoiceBank+750
	dc.l	UniVoiceBank+775
	dc.l	UniVoiceBank+800
	dc.l	UniVoiceBank+825
	dc.l	UniVoiceBank+850

UniVoicePtrs_Origins:
	dc.l	UniVoiceBank+0
	dc.l	UniVoiceBank+25
	dc.l	UniVoiceBank+50
	dc.l	UniVoice1103_03
	dc.l	UniVoiceBank+100
	dc.l	UniVoiceBank+850
	dc.l	UniVoice1103_06
	dc.l	UniVoiceBank+50
	dc.l	UniVoiceBank+200
	dc.l	UniVoiceBank+225
	dc.l	UniVoiceBank+250
	dc.l	UniVoiceBank+275
	dc.l	UniVoiceOrigins_0C
	dc.l	UniVoice1103_06
	dc.l	UniVoice1103_0E
	dc.l	UniVoiceOrigins_0F
	dc.l	UniVoiceBank+400
	dc.l	UniVoiceBank+425
	dc.l	UniVoiceBank+450
	dc.l	UniVoiceBank+475
	dc.l	UniVoiceBank+500
	dc.l	UniVoiceOrigins_15
	dc.l	UniVoiceBank+550
	dc.l	UniVoiceBank+575
	dc.l	UniVoiceBank+600
	dc.l	UniVoiceBank+625
	dc.l	UniVoiceBank+650
	dc.l	UniVoice1103_1B
	dc.l	UniVoiceBank+700
	dc.l	UniVoiceBank+725
	dc.l	UniVoiceBank+750
	dc.l	UniVoiceBank+775
	dc.l	UniVoiceBank+800
	dc.l	UniVoiceBank+825
	dc.l	UniVoiceBank+850

UniVoicePtrTables:
	dc.l	UniVoicePtrs_Retail
	dc.l	UniVoicePtrs_1103
	dc.l	UniVoicePtrs_Origins
