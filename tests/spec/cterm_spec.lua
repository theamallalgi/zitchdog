-- tests/spec/cterm_spec.lua: unit spec

-- INFO: 3 tests for the hex to 256-color converter.
-- INFO: black and white land on the first and last cube colors (16 and 231).
-- INFO: near grays use the gray ramp (#808080 gives 244, #0b080e gives 232).
-- INFO: anything that is not #rrggbb returns the string NONE

local cterm = require("zitchdog.common.cterm")

describe("cterm", function()
	it("maps pure colors onto the cube", function()
		eq(cterm.fromRgb(0x000000), 16)
		eq(cterm.fromRgb(0xffffff), 231)
	end)

	it("prefers the gray ramp for near grays", function()
		eq(cterm.fromRgb(0x808080), 244)
		eq(cterm.fromHex("#0b080e"), 232)
	end)

	it("returns NONE for anything but #rrggbb", function()
		eq(cterm.fromHex("NONE"), "NONE")
		eq(cterm.fromHex("#fff"), "NONE")
	end)
end)
