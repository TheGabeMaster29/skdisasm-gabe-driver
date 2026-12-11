#!/usr/bin/env lua

---------------------
-- End of settings --
---------------------

local common = require "build_tools.lua.common"

local message, abort = common.build_rom("sonic3k", "sonic3k", "-D Sonic3_Complete=1 -D AudioMapper=1", "-p=FF", false, "https://github.com/sonicretro/skdisasm")

if message then
	exit_code = false
end

if abort then
	os.exit(exit_code, true)
end

-- Append symbol table to the ROM.
local extra_tools = common.find_tools("debug symbol generator", "https://github.com/vladikcomper/md-modules", "https://github.com/sonicretro/skdisasm", "convsym")

os.execute(extra_tools.convsym .. " sonic3k.lst sonic3k.bin -input as_lst -range 0 FFFFFF -exclude -filter \"z[A-Z].+\" -a")

-- Correct the ROM's header with a proper checksum and end-of-ROM value.
common.fix_header("sonic3k.bin")

-- BlastEm rounds the file up to the next power of two. Above 4MB that is
-- 8MB, and its MK-1563 entry then parses $200000+ as a lock-on cartridge.
-- That slice is large enough, and its borrowed "ROM end" is inside game
-- data, so BlastEm turns the SSF mapper on for the fake cart. The 68000
-- fetches the symbol table instead of the image (VDP data-port freeze in
-- the standalone build). The mapper window is still 4MB: declare that, and
-- step the product id off MK-1563. The title string is unchanged, which is
-- what Genesis Plus GX matches for this cart.
local function blastem_over_4mb(filename)
	local rom = io.open(filename, "r+b")

	if rom == nil then
		return
	end

	local size = rom:seek("end")

	if size <= 0x400000 then
		rom:close()
		return
	end

	rom:seek("set", 0x180)
	if rom:read(14) == "GM MK-1563 -00" then
		rom:seek("set", 0x180)
		rom:write("GM MK-15630-00")
	end

	rom:seek("set", 0x1A4)
	rom:write(string.pack(">I4", 0x3FFFFF))
	rom:close()
end

blastem_over_4mb("sonic3k.bin")

os.exit(exit_code, false)
