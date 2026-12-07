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
