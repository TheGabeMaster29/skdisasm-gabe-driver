; HQ Sonic 2 drums. One file per instrument, played at several
; rates below. Bytes are 8-bit unsigned mono. Each file is the full
; master, not the short clip from the retail ROM. The retail bytes
; are a window inside that master. Inverted takes were flipped so
; that window matches the retail polarity.
; Storage rate is the rate at which this file is the master's own
; pitch. The DAC table plays slower or faster so the retail pitches
; still fit under 25100 Hz.

		incdac	KickHQ, "Sound/DAC/Sonic 2 HQ/Kick.pcm"
		incdac	SnareHQ, "Sound/DAC/Sonic 2 HQ/Snare.pcm"
		incdac	TimpaniHQ, "Sound/DAC/Sonic 2 HQ/Timpani.pcm"
		incdac	ClapHQ, "Sound/DAC/Sonic 2 HQ/Clap.pcm"
		incdac	ScratchHQ, "Sound/DAC/Sonic 2 HQ/Scratch.pcm"
		incdac	TomHQ, "Sound/DAC/Sonic 2 HQ/Tom.pcm"
		incdac	BongoHQ, "Sound/DAC/Sonic 2 HQ/Bongo.pcm"
