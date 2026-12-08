; Song bytes. With AudioMapper these are assembled into file page 8
; and shown at bank 7. The index in Music.asm stays in the low ROM.
; ---------------------------------------------------------------------------
; Music data ($01-$3F)
; ---------------------------------------------------------------------------

Music01:	include "Sound/Music/AIZ1.asm"
	even
Music02:	include "Sound/Music/AIZ2.asm"
	even
Music03:	include "Sound/Music/HCZ1.asm"
	even
Music04:	include "Sound/Music/HCZ2.asm"
	even
Music05: 	include "Sound/Music/MGZ1.asm"
	even
Music06:	include "Sound/Music/MGZ2.asm"
	even
Music07:	include "Sound/Music/CNZ1.asm"
	even
Music08:	include "Sound/Music/CNZ2.asm"
	even
	if SonicDriverVer==3
Music09:	include "Sound/Music/FBZ1 (Sonic 3).asm"
	else
Music09:	include "Sound/Music/FBZ1 (Sonic & Knuckles).asm"
	endif
	even
Music0A:	include "Sound/Music/FBZ2.asm"
	even
Music0B:	include "Sound/Music/ICZ1.asm"
	even
Music0C:	include "Sound/Music/ICZ2.asm"
	even
Music0D:	include "Sound/Music/LBZ1.asm"
	even
Music0E:	include "Sound/Music/LBZ2.asm"
	even
Music0F:	include "Sound/Music/MHZ1.asm"
	even
Music10:	include "Sound/Music/MHZ2.asm"
	even
Music11:	include "Sound/Music/SOZ1.asm"
	even
Music12:	include "Sound/Music/SOZ2.asm"
	even
Music13:	include "Sound/Music/LRZ1.asm"
	even
Music14:	include "Sound/Music/LRZ2.asm"
	even
	if SonicDriverVer==3
Music15:	include "Sound/Music/SSZ (Sonic 3).asm"
	else
Music15:	include "Sound/Music/SSZ (Sonic & Knuckles).asm"
	endif
	even
Music16:	include "Sound/Music/DEZ1.asm"
	even
Music17:	include "Sound/Music/DEZ2.asm"
	even
Music18:	include "Sound/Music/Miniboss (Sonic & Knuckles).asm"
	even
Music19:	include "Sound/Music/Zone Boss.asm"
	even
Music1A:	include "Sound/Music/DDZ.asm"
	even
Music1B:	include "Sound/Music/Pachinko.asm"
	even
Music1C:	include "Sound/Music/Special Stage.asm"
	even
Music1D:	include "Sound/Music/Slots.asm"
	even
Music1E:	include "Sound/Music/Gum Ball Machine.asm"
	even
	if SonicDriverVer==3
Music1F:	include "Sound/Music/Knuckles (Sonic 3).asm"
	else
Music1F:	include "Sound/Music/Knuckles (Sonic & Knuckles).asm"
	endif
	even
Music20:	include "Sound/Music/Azure Lake.asm"
	even
Music21:	include "Sound/Music/Balloon Park.asm"
	even
Music22:	include "Sound/Music/Desert Palace.asm"
	even
Music23:	include "Sound/Music/Chrome Gadget.asm"
	even
Music24:	include "Sound/Music/Endless Mine.asm"
	even
	if SonicDriverVer==3
Music25:	include "Sound/Music/Title (Sonic 3).asm"
	else
Music25:	include "Sound/Music/Title (Sonic & Knuckles).asm"
	endif
	even
Music26:	include "Sound/Music/Credits (Sonic 3).asm"
	even
Music27:	include "Sound/Music/Game Over.asm"
	even
	if SonicDriverVer==3
Music28:	include "Sound/Music/Continue (Sonic 3).asm"
	else
Music28:	include "Sound/Music/Continue (Sonic & Knuckles).asm"
	endif
	even
Music29:	include "Sound/Music/Level Outro.asm"
	even
	if SonicDriverVer==3
Music2A:	include "Sound/Music/1UP (Sonic 3).asm"
	else
Music2A:	include "Sound/Music/1UP (Sonic & Knuckles).asm"
	endif
	even
Music2B:	include "Sound/Music/Chaos Emerald.asm"
	even
	if SonicDriverVer==3
Music2C:	include "Sound/Music/Invincible (Sonic 3).asm"
	else
Music2C:	include "Sound/Music/Invincible (Sonic & Knuckles).asm"
	endif
	even
Music2D:	include "Sound/Music/Competition Menu.asm"
	even
Music2E:	include "Sound/Music/Miniboss (Sonic 3).asm"
	even
	if SonicDriverVer==3
Music2F:	include "Sound/Music/Menu (Sonic 3).asm"
	else
Music2F:	include "Sound/Music/Menu (Sonic & Knuckles).asm"
	endif
	even
Music30:	include "Sound/Music/Final Boss.asm"
	even
Music31:	include "Sound/Music/Countdown.asm"
	even
	if SonicDriverVer==3
Music32:	include "Sound/Music/Game Complete (Sonic 3).asm"
	else
Music32:	include "Sound/Music/Game Complete (Sonic & Knuckles).asm"
	endif
	even
Music33:	include "Sound/Music/Credits (Sonic & Knuckles).asm"
	even
	if Sonic3_Complete
Music3F:	include "Sound/Music/Yellow Desert.asm"
	even
	endif
