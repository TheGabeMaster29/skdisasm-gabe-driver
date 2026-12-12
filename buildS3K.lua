#!/usr/bin/env lua

---------------------
-- End of settings --
---------------------

local common = require "build_tools.lua.common"

local extra = os.getenv("ROM_EXTRA_DEFS") or ""
local defs = "-D Sonic3_Complete=1 -D AudioMapper=1"
if extra ~= "" then
	defs = defs .. " " .. extra
end

local message, abort = common.build_rom("sonic3k", "sonic3k", defs, "-p=FF", false, "https://github.com/sonicretro/skdisasm")

if message then
	exit_code = false
end

if abort then
	os.exit(exit_code, true)
end

local function current_branch()
	local handle = io.popen("git rev-parse --abbrev-ref HEAD 2>/dev/null")

	if handle == nil then
		return ""
	end

	local branch = handle:read("*l") or ""
	handle:close()
	return branch
end

-- Master builds stay symbol-free. Any other checkout, including experimental,
-- keeps the ConvSym table. The BlastEm serial patch below runs only when
-- that table pushes the file past 4MB.
if current_branch() ~= "master" then
	local extra_tools = common.find_tools("debug symbol generator", "https://github.com/vladikcomper/md-modules", "https://github.com/sonicretro/skdisasm", "convsym")

	os.execute(extra_tools.convsym .. " sonic3k.lst sonic3k.bin -input as_lst -range 0 FFFFFF -exclude -filter \"z[A-Z].+\" -a")
end

-- Correct the ROM's header with a proper checksum and end-of-ROM value.
common.fix_header("sonic3k.bin")

-- BlastEm's MK-1563 entry maps $200000+ as a lock-on cart. Once ConvSym
-- pushes the file past 4MB, that slice is parsed as its own cartridge and
-- the 68000 runs the symbol table (VDP data-port freeze). Step the product
-- id off MK-1563 so the entry misses. Leave the ROM end at the real file
-- end: forcing $3FFFFF selects BlastEm's full SSF map, and standalone
-- 1.0.0 on Windows then dies at MegaPCM_LoadDriver ($2E2E68), the first
-- jsr above the fixed 512KB bank. The title string is unchanged, which is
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

	rom:close()
end

blastem_over_4mb("sonic3k.bin")

os.exit(exit_code, false)
