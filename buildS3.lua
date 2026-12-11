#!/usr/bin/env lua

---------------------
-- End of settings --
---------------------

local common = require "build_tools.lua.common"

local message, abort = common.build_rom("s3", "s3built", "", "-p=FF", false, "https://github.com/sonicretro/skdisasm")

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

-- Master builds stay symbol-free. Any other checkout keeps the ConvSym table.
if current_branch() ~= "master" then
	local extra_tools = common.find_tools("debug symbol generator", "https://github.com/vladikcomper/md-modules", "https://github.com/sonicretro/skdisasm", "convsym")

	os.execute(extra_tools.convsym .. " s3.lst s3built.bin -input as_lst -range 0 FFFFFF -exclude -filter \"z[A-Z].+\" -a")
end

-- Correct the ROM's header with a proper checksum and end-of-ROM value.
common.fix_header("s3built.bin")

os.exit(exit_code, false)
