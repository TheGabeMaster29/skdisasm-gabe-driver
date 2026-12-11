; ========SONIC 1 GIT EQUATES========

; ---FLAGS---
SMPS_RingSFXBehaviour		= 1
;	| If 1, SndID_Ring alternates between the left and right speakers.
;
SMPS_GloopSFXBehaviour		= 0
;	| If 1, SndID_Gloop only plays on every other call.
;
SMPS_PushSFXBehaviour		= 0
;	| If 1, sfx_push plays similarly to a continuous SFX.
;
SMPS_EnableSpecSFX		= 0
;	| If 1, include the Special SFX system. Used by S1's waterfall SFX
;
SMPS_EnableSpinDashSFX		= 1
;	| If 1, include S2's spin dash SFX pitch system
;
SMPS_EnableContSFX		= 1
;	| If 1, include S3K's continuous SFX system
;
SMPS_First_ContSFX		= sfx_SlideSkidLoud
;	| Set this to the sound ID of your first continuous SFX. This ID must be a higher number than any of your normal SFXes
;	| (Default value is S&K's)
;
SMPS_IdlingSegaSound		= 0
;	| If 1, the Sega sound makes the 68k idle. Needed for stock Sonic 1
;
SMPS_EnableUniversalVoiceBank	= 1
;	| If 1, include the Universal Voice Bank, used by S3 and S&K
;
SMPS_EnablePlaySoundLocal	= 0
;	| If 1, SMPS_PlaySoundLocal is included
;
SMPS_EnableModulationEnvelopes	= 1
;	| If 1, modulation envelope support is included
;
SMPS_IsOn32X			= 0
;	| If 1, DAC driver is made compatible with the 32X
;
SMPS_EnablePWM			= 0
;	| If 1, support for four PWM tracks is added
;
SMPS_Asserts			= 0
;	| If 1, some debugging logic is enabled to catch broken behaviour in songs and sounds.
;
SMPS_SoundTest			= 0
;	| If 1, some some extra logic for my 'sound test' homebrew is enabled.
;
SMPS_Z80NoAttack		= 1
;	| Default copied into v_smps_no_attack when the driver loads. The sound
;	| options menu can change that byte afterwards. Playback reads
;	| v_smps_no_attack_run, copied from it when a song starts.
;	| If 1, smpsNoAttack matches SMPS Z80 (Sonic 3 / S&K): the flag keeps the
;	| channel from keying on. A tie after silence stays silent, which is why
;	| the drowning theme's FM3 plays almost nothing, and why an FM note held
;	| with smpsNoAttack does not restart after an SFX releases the channel.
;	| If 0, smpsNoAttack matches SMPS 68k (Sonic 1 / 2) and keys the note on.
;
SMPS_DelayFirstFrame		= 1
;	| Default copied into v_smps_delay_frame when the driver loads.
;	| Playback reads v_smps_delay_run, copied when a song starts.
;	| If 1, match the original Sonic 3 & Knuckles Z80 driver. The tempo
;	| check runs before the notes, and the counter starts at 0. The Z80
;	| waits before the song exists and only then seeds the counter, so
;	| the first tick must not add the tempo again. If 0, the counter
;	| still starts at 0 and the check runs after the notes.
;
SMPS_Z80DACInterrupts		= 1
;	| If 1, build the "Z80 DAC INTERRUPTS" row and the stall behind it.
;	| The row still defaults to off. Playback reads v_smps_z80_dac_run,
;	| copied when a song starts, same as the switches below. If 0, the
;	| row, the SRAM load/store, and the stall are left out. The SRAM
;	| word stays reserved so the title-card address does not move.
;	| The stall hits the primary DAC channel only. A FLAGS_SFX sample
;	| (the Sega chant) keeps its pitch and is never frozen.
;
SMPS_EnableFM6			= 0
;	| Default copied into v_smps_enable_fm6 when the driver loads.
;	| The track list is chosen from this byte when the song loads.
;	| Note-on reads v_smps_fm6_run, copied at that same start, so turning
;	| FM6 off does not mute the channel until the song starts again.
;	| If 1, a song may play the FM6 channel, which takes the YM2612 channel
;	| away from DAC. If 0, FM6 is not used, matching Sonic 3's original
;	| driver: a header that lists an FM6 track is skipped and DAC stays on.
;
SMPS_SoundOptionsMenu		= 1
;	| If 1, Sonic 3 & Knuckles includes the Sound Options menu. The S3
;	| title always has a SOUND line. Sound Test under it stays behind the
;	| level select cheat. Level select grows a
;	| SOUND OPTIONS row, and that screen can change the drum kit and
;	| the three switches above. Those choices are
;	| loaded and saved in the unused SRAM tail. DAC_KitCycle.asm then
;	| replaces the next drum hit. If 0, none of that is built.
;	| DAC_Remap.asm is the only drum map, so an edit there is what plays,
;	| and the switches stay at the defaults above. Sonic 3 Alone does not
;	| read this flag: s3.asm leaves the menu out and does not apply the
;	| kit cycle.

; Level select drum-kit cycle. 0 is retail Sonic 3 / S&K.
; The two S3D-only drums are part of that kit. S12 is S1 plus S2 extras.
; Later kits need their sample banks below switched on.
; Ids 0-3 are what old saves stored. HQ2 is 4, appended, so a save
; from before this kit still means S3K / S2 / S1P / S2P.
; Right from S3K lands on HQ2. That order is the menu tables, not the ids.
DACKit_S3K			= 0
DACKit_S12			= 1
DACKit_S1P			= 2
DACKit_S2P			= 3
DACKit_HQ2			= 4
DACKit__Last			= 4

; Sound Options "UVB" row. Default uses each song's smpsHeaderVoiceUVB* bank.
UVB_Opt_Origins			= 0
UVB_Opt_1103			= 1
UVB_Opt_Retail			= 2
UVB_Opt_Default			= 3
UVB_Opt__Last			= 3

; Song header voice-word bank ids (smpsHeaderVoiceUVB*).
UVB_Bank_Retail			= 0
UVB_Bank_1103			= 1
UVB_Bank_Origins		= 2


SMPS_S1DACSamples		= 1
SMPS_S2DACSamples		= 1
SMPS_S3DACSamples		= 1
SMPS_SKDACSamples		= 1
SMPS_S3DDACSamples		= 1
SMPS_SCDACSamples		= 0

SMPS_S1PSGEnvelopes		= 0
SMPS_S2PSGEnvelopes		= 0
SMPS_S3PSGEnvelopes		= 1
SMPS_SKPSGEnvelopes		= 1
SMPS_S3DPSGEnvelopes		= 0
SMPS_KCPSGEnvelopes		= 0

; ---DISASM-DEPENDANT VARIABLES AND FUNCTIONS---
SoundDriverLoad			= SMPS_LoadDACDriver

PlayMusic			= SMPS_QueueSound1
Play_Music			= SMPS_QueueSound1
PlaySound			= SMPS_QueueSound1
Play_Sound			= SMPS_QueueSound1
PlaySFX				= SMPS_QueueSound2
Play_SFX			= SMPS_QueueSound2
PlaySound_Special		= SMPS_QueueSound2
Play_Sound_2			= SMPS_QueueSound2
PlaySound_Unused		= SMPS_QueueSound3
Play_Sample			= SMPS_PlayDACSample

mus_FadeOut			= mus_Fade
mus_StopSFX			= sfx_Stop

Clone_Driver_RAM		= (-(Snd_driver_RAM&$80000000)<<1)|Snd_driver_RAM

; ---SOUND ID BOUNDARIES---
MusID__First			= mus__First
;	| ID of your first song
;
MusID__End			= mus__Last+1
	if Sonic3_Complete && MOMPASS>1
		if mus_YellowDesert<>$3F
			fatal "Yellow Desert must be sound test ID $3F (got \{mus_YellowDesert})"
		endif
		if mus__Last<>$3F
			fatal "Complete music range must end at $3F so $40 stays the first SFX"
		endif
		if MusID__End<>SndID__First
			fatal "Music/SFX boundary moved; $40 must still be the first SFX"
		endif
	endif
;	| ID of your last song+1
;
SndID__First			= sfx__First
;	| ID of your first SFX
;
SndID__End			= sfx__Last+1
;	| ID of your last SFX+1
;
FlgID__First			= flg__First
;	| ID of your first command
;
FlgID__End			= flg__Last+1
;	| ID of your last command+1
;

; ---MUSIC CONSTANTS---
MusID_ExtraLife			= mus_ExtraLife
;	| ID of your Extra Life jingle
;

; ---SFX CONSTANTS---
SndID_Ring			= sfx_RingRight
;	| ID of your ring SFX
;
SndID_RingLeft			= sfx_RingLeft
;	| ID of your alternate ring SFX
;
SndID_SpindashRev		= sfx_Spindash
;	| Set this to the ID of your Spin Dash SFX (if you have one). Use with EnableSpinDashSFX
;
