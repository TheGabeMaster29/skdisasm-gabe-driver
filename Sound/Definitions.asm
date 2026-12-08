; s3.asm does not pass Sonic3_Complete. The Complete ROM sets it to 1.
	ifndef Sonic3_Complete
Sonic3_Complete = 0
	endif

	include "Sound/Engine/Macros.asm"
	include "Sound/Engine/MegaPCM.Macros.asm"
	include "Sound/Sound IDs.asm"
	include "Sound/Settings.asm"
	include "Sound/Engine/RAM.asm"
	include "Sound/Engine/Constants.asm"
	include "Sound/Engine/_smps2asm_inc.asm"
