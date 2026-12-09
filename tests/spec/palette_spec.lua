-- tests/spec/palette_spec.lua: unit spec

-- INFO: grape and pine must have exactly the same color names,
-- INFO: nothing missing and nothing extra. every value must be a valid #rrggbb

local palettes = require("zitchdog.common.palette").variants

describe("palette", function()
	local reference = palettes.grape

	for variant, palette in pairs(palettes) do
		it(variant .. " has the same color names as grape", function()
			for name in pairs(reference) do
				ok(palette[name], variant .. " is missing '" .. name .. "'")
			end
			for name in pairs(palette) do
				ok(reference[name], variant .. " has extra color '" .. name .. "'")
			end
		end)

		it(variant .. " only has valid #rrggbb values", function()
			for name, value in pairs(palette) do
				ok(value:match("^#%x%x%x%x%x%x$"), variant .. "." .. name .. " = " .. tostring(value))
			end
		end)
	end
end)
