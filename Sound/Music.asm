; ---------------------------------------------------------------------------
; Music metadata (pointers, speed shoes tempos, flags)
; ---------------------------------------------------------------------------

MusicIndex:
; Levels
ptr_mus01:		SMPS_MUSIC_METADATA	Music01, s3TempotoS1($FF), 0
ptr_mus02:		SMPS_MUSIC_METADATA	Music02, s3TempotoS1($FF), 0
ptr_mus03:		SMPS_MUSIC_METADATA	Music03, s3TempotoS1($FF), 0
ptr_mus04:		SMPS_MUSIC_METADATA	Music04, s3TempotoS1($FF), 0
ptr_mus05:		SMPS_MUSIC_METADATA	Music05, s3TempotoS1($FF), 0
ptr_mus06:		SMPS_MUSIC_METADATA	Music06, s3TempotoS1($FF), 0
ptr_mus07:		SMPS_MUSIC_METADATA	Music07, s3TempotoS1($FF), 0
ptr_mus08:		SMPS_MUSIC_METADATA	Music08, s3TempotoS1($FF), 0
ptr_mus09:		SMPS_MUSIC_METADATA	Music09, s3TempotoS1($FF), 0
ptr_mus0A:		SMPS_MUSIC_METADATA	Music0A, s3TempotoS1($FF), 0
ptr_mus0B:		SMPS_MUSIC_METADATA	Music0B, s3TempotoS1($FF), 0
ptr_mus0C:		SMPS_MUSIC_METADATA	Music0C, s3TempotoS1($FF), 0
ptr_mus0D:		SMPS_MUSIC_METADATA	Music0D, s3TempotoS1($FF), 0
ptr_mus0E:		SMPS_MUSIC_METADATA	Music0E, s3TempotoS1($FF), 0
ptr_mus0F:		SMPS_MUSIC_METADATA	Music0F, s3TempotoS1($FF), 0
ptr_mus10:		SMPS_MUSIC_METADATA	Music10, s3TempotoS1($FF), 0
ptr_mus11:		SMPS_MUSIC_METADATA	Music11, s3TempotoS1($FF), 0
ptr_mus12:		SMPS_MUSIC_METADATA	Music12, s3TempotoS1($FF), 0
ptr_mus13:		SMPS_MUSIC_METADATA	Music13, s3TempotoS1($FF), 0
ptr_mus14:		SMPS_MUSIC_METADATA	Music14, s3TempotoS1($FF), 0
ptr_mus15:		SMPS_MUSIC_METADATA	Music15, s3TempotoS1($FF), 0
ptr_mus16:		SMPS_MUSIC_METADATA	Music16, s3TempotoS1($FF), 0
ptr_mus17:		SMPS_MUSIC_METADATA	Music17, s3TempotoS1($FF), 0
ptr_mus18:		SMPS_MUSIC_METADATA	Music18, s3TempotoS1($FF), 0
ptr_mus19:		SMPS_MUSIC_METADATA	Music19, s3TempotoS1($FF), 0
ptr_mus1A:		SMPS_MUSIC_METADATA	Music1A, s3TempotoS1($FF), 0
ptr_mus1B:		SMPS_MUSIC_METADATA	Music1B, s3TempotoS1($FF), 0
ptr_mus1C:		SMPS_MUSIC_METADATA	Music1C, s3TempotoS1($FF), 0
ptr_mus1D:		SMPS_MUSIC_METADATA	Music1D, s3TempotoS1($FF), 0
ptr_mus1E:		SMPS_MUSIC_METADATA	Music1E, s3TempotoS1($FF), 0
ptr_mus1F:		SMPS_MUSIC_METADATA	Music1F, s3TempotoS1($FF), 0
ptr_mus20:		SMPS_MUSIC_METADATA	Music20, s3TempotoS1($FF), 0
ptr_mus21:		SMPS_MUSIC_METADATA	Music21, s3TempotoS1($FF), 0
ptr_mus22:		SMPS_MUSIC_METADATA	Music22, s3TempotoS1($FF), 0
ptr_mus23:		SMPS_MUSIC_METADATA	Music23, s3TempotoS1($FF), 0
ptr_mus24:		SMPS_MUSIC_METADATA	Music24, s3TempotoS1($FF), 0
ptr_mus25:		SMPS_MUSIC_METADATA	Music25, s3TempotoS1($FF), 0
ptr_mus26:		SMPS_MUSIC_METADATA	Music26, s3TempotoS1($FF), 0
ptr_mus27:		SMPS_MUSIC_METADATA	Music27, s3TempotoS1($FF), 0
ptr_mus28:		SMPS_MUSIC_METADATA	Music28, s3TempotoS1($FF), 0
ptr_mus29:		SMPS_MUSIC_METADATA	Music29, s3TempotoS1($FF), 0
ptr_mus2A:		SMPS_MUSIC_METADATA	Music2A, s3TempotoS1($FF), 0
ptr_mus2B:		SMPS_MUSIC_METADATA	Music2B, s3TempotoS1($FF), 0
ptr_mus2C:		SMPS_MUSIC_METADATA	Music2C, s3TempotoS1($FF), 0
ptr_mus2D:		SMPS_MUSIC_METADATA	Music2D, s3TempotoS1($FF), 0
ptr_mus2E:		SMPS_MUSIC_METADATA	Music2E, s3TempotoS1($FF), 0
ptr_mus2F:		SMPS_MUSIC_METADATA	Music2F, s3TempotoS1($FF), 0
ptr_mus30:		SMPS_MUSIC_METADATA	Music30, s3TempotoS1($FF), 0
ptr_mus31:		SMPS_MUSIC_METADATA	Music31, s3TempotoS1($FF), SMPS_MUSIC_METADATA_FORCE_PAL_SPEED
ptr_mus32:		SMPS_MUSIC_METADATA	Music32, s3TempotoS1($FF), 0
ptr_mus33:		SMPS_MUSIC_METADATA	Music33, s3TempotoS1($FF), 0
	if Sonic3_Complete
; $34 is the S3D picker. SongVersion_Retarget swaps the header.
; The metadata here only supplies the speed-shoes tempo byte.
; $35-$3E stay empty so Yellow Desert remains ID $3F.
ptr_mus34:		SMPS_MUSIC_METADATA	S3D_GreenGZ1, s3TempotoS1($FF), 0
ptr_mus35:		dc.l	0
ptr_mus36:		dc.l	0
ptr_mus37:		dc.l	0
ptr_mus38:		dc.l	0
ptr_mus39:		dc.l	0
ptr_mus3A:		dc.l	0
ptr_mus3B:		dc.l	0
ptr_mus3C:		dc.l	0
ptr_mus3D:		dc.l	0
ptr_mus3E:		dc.l	0
ptr_mus3F:		SMPS_MUSIC_METADATA	Music3F, s3TempotoS1($FF), 0
	endif

ptr_musend

; Song bytes live in Music Data.asm. AudioMapper places that file in
; page 8; otherwise it stays here, right after the index.
	if ~~AudioMapper
	include "Sound/Music Data.asm"
	endif
