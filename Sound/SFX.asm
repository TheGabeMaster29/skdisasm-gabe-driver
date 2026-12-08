; ---------------------------------------------------------------------------
; SFX metadata (pointers, priorities, flags)

; Priority of sound. New music or SFX must have a priority higher than or equal
; to what is stored in v_sndprio or it won't play. If bit 7 of new priority is
; set ($80 and up), the new music or SFX will not set its priority -- meaning
; any music or SFX can override it (as long as it can override whatever was
; playing before). Usually, SFX will only override SFX, special SFX ($D0-$DF)
; will only override special SFX and music will only override music.
; Of course, this isn't the case anymore, as priorities no longer apply to
; special SFX or music.
; TODO Maybe I should make it apply to Special SFX, too.
; ---------------------------------------------------------------------------

SoundIndex:
ptr_snd40:	SMPS_SFX_METADATA	Sound40, $70, 0
ptr_snd41:	SMPS_SFX_METADATA	Sound41, $70, 0
ptr_snd42:	SMPS_SFX_METADATA	Sound42, $70, 0
ptr_snd43:	SMPS_SFX_METADATA	Sound43, $70, 0
ptr_snd44:	SMPS_SFX_METADATA	Sound44, $70, 0
ptr_snd45:	SMPS_SFX_METADATA	Sound45, $70, 0
ptr_snd46:	SMPS_SFX_METADATA	Sound46, $70, 0
ptr_snd47:	SMPS_SFX_METADATA	Sound47, $70, 0
ptr_snd48:	SMPS_SFX_METADATA	Sound48, $70, 0
ptr_snd49:	SMPS_SFX_METADATA	Sound49, $70, 0
ptr_snd4A:	SMPS_SFX_METADATA	Sound4A, $70, 0
ptr_snd4B:	SMPS_SFX_METADATA	Sound4B, $70, 0
ptr_snd4C:	SMPS_SFX_METADATA	Sound4C, $70, 0
ptr_snd4D:	SMPS_SFX_METADATA	Sound4D, $70, 0
ptr_snd4E:	SMPS_SFX_METADATA	Sound4E, $70, 0
ptr_snd4F:	SMPS_SFX_METADATA	Sound4F, $70, 0
ptr_snd50:	SMPS_SFX_METADATA	Sound50, $70, 0
ptr_snd51:	SMPS_SFX_METADATA	Sound51, $70, 0
ptr_snd52:	SMPS_SFX_METADATA	Sound52, $70, 0
ptr_snd53:	SMPS_SFX_METADATA	Sound53, $70, 0
ptr_snd54:	SMPS_SFX_METADATA	Sound54, $70, 0
ptr_snd55:	SMPS_SFX_METADATA	Sound55, $70, 0
ptr_snd56:	SMPS_SFX_METADATA	Sound56, $70, 0
ptr_snd57:	SMPS_SFX_METADATA	Sound57, $70, 0
ptr_snd58:	SMPS_SFX_METADATA	Sound58, $70, 0
ptr_snd59:	SMPS_SFX_METADATA	Sound59, $70, 0
ptr_snd5A:	SMPS_SFX_METADATA	Sound5A, $70, 0
ptr_snd5B:	SMPS_SFX_METADATA	Sound5B, $70, 0
ptr_snd5C:	SMPS_SFX_METADATA	Sound5C, $70, 0
ptr_snd5D:	SMPS_SFX_METADATA	Sound5D, $70, 0
ptr_snd5E:	SMPS_SFX_METADATA	Sound5E, $70, 0
ptr_snd5F:	SMPS_SFX_METADATA	Sound5F, $70, 0
ptr_snd60:	SMPS_SFX_METADATA	Sound60, $70, 0
ptr_snd61:	SMPS_SFX_METADATA	Sound61, $70, 0
ptr_snd62:	SMPS_SFX_METADATA	Sound62, $70, 0
ptr_snd63:	SMPS_SFX_METADATA	Sound63, $70, 0
ptr_snd64:	SMPS_SFX_METADATA	Sound64, $70, 0
ptr_snd65:	SMPS_SFX_METADATA	Sound65, $70, 0
ptr_snd66:	SMPS_SFX_METADATA	Sound66, $70, 0
ptr_snd67:	SMPS_SFX_METADATA	Sound67, $70, 0
ptr_snd68:	SMPS_SFX_METADATA	Sound68, $70, 0
ptr_snd69:	SMPS_SFX_METADATA	Sound69, $70, 0
ptr_snd6A:	SMPS_SFX_METADATA	Sound6A, $70, 0
ptr_snd6B:	SMPS_SFX_METADATA	Sound6B, $70, 0
ptr_snd6C:	SMPS_SFX_METADATA	Sound6C, $70, 0
ptr_snd6D:	SMPS_SFX_METADATA	Sound6D, $70, 0
ptr_snd6E:	SMPS_SFX_METADATA	Sound6E, $70, 0
ptr_snd6F:	SMPS_SFX_METADATA	Sound6F, $70, 0
ptr_snd70:	SMPS_SFX_METADATA	Sound70, $70, 0
ptr_snd71:	SMPS_SFX_METADATA	Sound71, $70, 0
ptr_snd72:	SMPS_SFX_METADATA	Sound72, $70, 0
ptr_snd73:	SMPS_SFX_METADATA	Sound73, $70, 0
ptr_snd74:	SMPS_SFX_METADATA	Sound74, $70, 0
ptr_snd75:	SMPS_SFX_METADATA	Sound75, $70, 0
ptr_snd76:	SMPS_SFX_METADATA	Sound76, $70, 0
ptr_snd77:	SMPS_SFX_METADATA	Sound77, $70, 0
ptr_snd78:	SMPS_SFX_METADATA	Sound78, $70, 0
ptr_snd79:	SMPS_SFX_METADATA	Sound79, $70, 0
ptr_snd7A:	SMPS_SFX_METADATA	Sound7A, $70, 0
ptr_snd7B:	SMPS_SFX_METADATA	Sound7B, $70, 0
ptr_snd7C:	SMPS_SFX_METADATA	Sound7C, $70, 0
ptr_snd7D:	SMPS_SFX_METADATA	Sound7D, $70, 0
ptr_snd7E:	SMPS_SFX_METADATA	Sound7E, $70, 0
ptr_snd7F:	SMPS_SFX_METADATA	Sound7F, $70, 0
ptr_snd80:	SMPS_SFX_METADATA	Sound80, $70, 0
ptr_snd81:	SMPS_SFX_METADATA	Sound81, $70, 0
ptr_snd82:	SMPS_SFX_METADATA	Sound82, $70, 0
ptr_snd83:	SMPS_SFX_METADATA	Sound83, $70, 0
ptr_snd84:	SMPS_SFX_METADATA	Sound84, $70, 0
ptr_snd85:	SMPS_SFX_METADATA	Sound85, $70, 0
ptr_snd86:	SMPS_SFX_METADATA	Sound86, $70, 0
ptr_snd87:	SMPS_SFX_METADATA	Sound87, $70, 0
ptr_snd88:	SMPS_SFX_METADATA	Sound88, $70, 0
ptr_snd89:	SMPS_SFX_METADATA	Sound89, $70, 0
ptr_snd8A:	SMPS_SFX_METADATA	Sound8A, $70, 0
ptr_snd8B:	SMPS_SFX_METADATA	Sound8B, $70, 0
ptr_snd8C:	SMPS_SFX_METADATA	Sound8C, $70, 0
ptr_snd8D:	SMPS_SFX_METADATA	Sound8D, $70, 0
ptr_snd8E:	SMPS_SFX_METADATA	Sound8E, $70, 0
ptr_snd8F:	SMPS_SFX_METADATA	Sound8F, $70, 0
ptr_snd90:	SMPS_SFX_METADATA	Sound90, $70, 0
ptr_snd91:	SMPS_SFX_METADATA	Sound91, $70, 0
ptr_snd92:	SMPS_SFX_METADATA	Sound92, $70, 0
ptr_snd93:	SMPS_SFX_METADATA	Sound93, $70, 0
ptr_snd94:	SMPS_SFX_METADATA	Sound94, $70, 0
ptr_snd95:	SMPS_SFX_METADATA	Sound95, $70, 0
ptr_snd96:	SMPS_SFX_METADATA	Sound96, $70, 0
ptr_snd97:	SMPS_SFX_METADATA	Sound97, $70, 0
ptr_snd98:	SMPS_SFX_METADATA	Sound98, $70, 0
ptr_snd99:	SMPS_SFX_METADATA	Sound99, $70, 0
ptr_snd9A:	SMPS_SFX_METADATA	Sound9A, $70, 0
ptr_snd9B:	SMPS_SFX_METADATA	Sound9B, $70, 0
ptr_snd9C:	SMPS_SFX_METADATA	Sound9C, $70, 0
ptr_snd9D:	SMPS_SFX_METADATA	Sound9D, $70, 0
ptr_snd9E:	SMPS_SFX_METADATA	Sound9E, $70, 0
ptr_snd9F:	SMPS_SFX_METADATA	Sound9F, $70, 0
ptr_sndA0:	SMPS_SFX_METADATA	SoundA0, $70, 0
ptr_sndA1:	SMPS_SFX_METADATA	SoundA1, $70, 0
ptr_sndA2:	SMPS_SFX_METADATA	SoundA2, $70, 0
ptr_sndA3:	SMPS_SFX_METADATA	SoundA3, $70, 0
ptr_sndA4:	SMPS_SFX_METADATA	SoundA4, $70, 0
ptr_sndA5:	SMPS_SFX_METADATA	SoundA5, $70, 0
ptr_sndA6:	SMPS_SFX_METADATA	SoundA6, $70, 0
ptr_sndA7:	SMPS_SFX_METADATA	SoundA7, $70, 0
ptr_sndA8:	SMPS_SFX_METADATA	SoundA8, $70, 0
ptr_sndA9:	SMPS_SFX_METADATA	SoundA9, $70, 0
ptr_sndAA:	SMPS_SFX_METADATA	SoundAA, $70, 0
ptr_sndAB:	SMPS_SFX_METADATA	SoundAB, $70, 0
ptr_sndAC:	SMPS_SFX_METADATA	SoundAC, $70, 0
ptr_sndAD:	SMPS_SFX_METADATA	SoundAD, $70, 0
ptr_sndAE:	SMPS_SFX_METADATA	SoundAE, $70, 0
ptr_sndAF:	SMPS_SFX_METADATA	SoundAF, $70, 0
ptr_sndB0:	SMPS_SFX_METADATA	SoundB0, $70, 0
ptr_sndB1:	SMPS_SFX_METADATA	SoundB1, $70, 0
ptr_sndB2:	SMPS_SFX_METADATA	SoundB2, $70, 0
ptr_sndB3:	SMPS_SFX_METADATA	SoundB3, $70, 0
ptr_sndB4:	SMPS_SFX_METADATA	SoundB4, $70, 0
ptr_sndB5:	SMPS_SFX_METADATA	SoundB5, $70, 0
ptr_sndB6:	SMPS_SFX_METADATA	SoundB6, $70, 0
ptr_sndB7:	SMPS_SFX_METADATA	SoundB7, $70, 0
ptr_sndB8:	SMPS_SFX_METADATA	SoundB8, $70, 0
ptr_sndB9:	SMPS_SFX_METADATA	SoundB9, $70, 0
ptr_sndBA:	SMPS_SFX_METADATA	SoundBA, $70, 0
ptr_sndBB:	SMPS_SFX_METADATA	SoundBB, $70, 0
ptr_sndBC:	SMPS_SFX_METADATA	SoundBC, $70, 0
ptr_sndBD:	SMPS_SFX_METADATA	SoundBD, $70, 0
ptr_sndBE:	SMPS_SFX_METADATA	SoundBE, $70, 0
ptr_sndBF:	SMPS_SFX_METADATA	SoundBF, $70, 0
ptr_sndC0:	SMPS_SFX_METADATA	SoundC0, $70, 0
ptr_sndC1:	SMPS_SFX_METADATA	SoundC1, $70, 0
ptr_sndC2:	SMPS_SFX_METADATA	SoundC2, $70, 0
ptr_sndC3:	SMPS_SFX_METADATA	SoundC3, $70, 0
ptr_sndC4:	SMPS_SFX_METADATA	SoundC4, $70, 0
ptr_sndC5:	SMPS_SFX_METADATA	SoundC5, $70, 0
ptr_sndC6:	SMPS_SFX_METADATA	SoundC6, $70, 0
ptr_sndC7:	SMPS_SFX_METADATA	SoundC7, $70, 0
ptr_sndC8:	SMPS_SFX_METADATA	SoundC8, $70, 0
ptr_sndC9:	SMPS_SFX_METADATA	SoundC9, $70, 0
ptr_sndCA:	SMPS_SFX_METADATA	SoundCA, $70, 0
ptr_sndCB:	SMPS_SFX_METADATA	SoundCB, $70, 0
ptr_sndCC:	SMPS_SFX_METADATA	SoundCC, $70, 0
ptr_sndCD:	SMPS_SFX_METADATA	SoundCD, $70, 0
ptr_sndCE:	SMPS_SFX_METADATA	SoundCE, $70, 0
ptr_sndCF:	SMPS_SFX_METADATA	SoundCF, $70, 0
ptr_sndD0:	SMPS_SFX_METADATA	SoundD0, $70, 0
ptr_sndD1:	SMPS_SFX_METADATA	SoundD1, $70, 0
ptr_sndD2:	SMPS_SFX_METADATA	SoundD2, $70, 0
ptr_sndD3:	SMPS_SFX_METADATA	SoundD3, $70, 0
ptr_sndD4:	SMPS_SFX_METADATA	SoundD4, $70, 0
ptr_sndD5:	SMPS_SFX_METADATA	SoundD5, $70, 0
ptr_sndD6:	SMPS_SFX_METADATA	SoundD6, $70, 0
ptr_sndD7:	SMPS_SFX_METADATA	SoundD7, $70, 0
ptr_sndD8:	SMPS_SFX_METADATA	SoundD8, $70, 0
ptr_sndD9:	SMPS_SFX_METADATA	SoundD9, $70, 0
ptr_sndDA:	SMPS_SFX_METADATA	SoundDA, $70, 0
ptr_sndDB:	SMPS_SFX_METADATA	SoundDB, $70, 0
ptr_sndDC:	SMPS_SFX_METADATA	SoundDC, $70, 0
ptr_sndDD:	SMPS_SFX_METADATA	SoundDD, $70, 0
ptr_sndDE:	SMPS_SFX_METADATA	SoundDE, $70, 0
ptr_sndDF:	SMPS_SFX_METADATA	SoundDF, $70, 0
ptr_sndE0:	SMPS_SFX_METADATA	SoundE0, $70, 0
ptr_sndE1:	SMPS_SFX_METADATA	SoundE1, $70, 0
ptr_sndE2:	SMPS_SFX_METADATA	SoundE2, $70, 0
ptr_sndE3:	SMPS_SFX_METADATA	SoundE3, $70, 0
ptr_sndE4:	SMPS_SFX_METADATA	SoundE4, $70, 0
ptr_sndE5:	SMPS_SFX_METADATA	SoundE5, $70, 0
ptr_sndE6:	SMPS_SFX_METADATA	SoundE6, $70, 0
ptr_sndE7:	SMPS_SFX_METADATA	SoundE7, $70, 0
ptr_sndE8:	SMPS_SFX_METADATA	SoundE8, $70, 0
ptr_sndend

; SFX bytes live in SFX Data.asm. Same rule as the songs.
	if ~~AudioMapper
	include "Sound/SFX Data.asm"
	endif
