; s3.asm does not pass Sonic3_Complete. The Complete ROM sets it to 1.
	ifndef Sonic3_Complete
Sonic3_Complete = 0
	endif

; Pinned Sega mapper page for song and SFX bytes. DAC samples stay in the
; low ROM. 0 keeps the flat layout. Alone forces 0: that image does not
; page, and the lock-on path owns $200000-$3FFFFF.
	ifndef AudioMapper
AudioMapper set 0
	endif
	if Sonic3_Complete=0
		if AudioMapper
AudioMapper set 0
		endif
	endif
; Bank 7 is the pinned page. Genesis Plus GX forces a 4MB mask on a
; ROM named SONIC & KNUCKLES, so a page past 4MB aliases into the
; bottom of the cart. The songs fit in the free half-meg at $380000,
; which is page 7 of the linear image, and that page stays mapped.
AudioMapper_Window = $380000
AudioMapper_Page = 7
AudioMapper_PageFile = AudioMapper_Window
AudioMapper_Delta = AudioMapper_PageFile-AudioMapper_Window

	include "Sound/Engine/Macros.asm"
	include "Sound/Engine/MegaPCM.Macros.asm"
	include "Sound/Sound IDs.asm"
	include "Sound/Settings.asm"
	include "Sound/Engine/RAM.asm"
	include "Sound/Engine/Constants.asm"
	include "Sound/Engine/_smps2asm_inc.asm"
