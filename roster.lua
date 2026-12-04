-- Independent roster geometry helpers.
-- Keep slot placement and clipping rules here instead of scattering them
-- through the main selection-screen renderer.

local roster = {}

function roster.cellPosition(col, row, slotSize, slotSpacing, rowsPerUniverse, universeGap)
	col = math.max(1, math.floor(tonumber(col) or 1))
	row = math.max(1, math.floor(tonumber(row) or 1))
	slotSize = math.max(1, tonumber(slotSize) or 49)
	slotSpacing = math.max(0, tonumber(slotSpacing) or 5)
	rowsPerUniverse = math.max(1, math.floor(tonumber(rowsPerUniverse) or 5))
	universeGap = math.max(0, tonumber(universeGap) or 18)

	local pitch = slotSize + slotSpacing
	local groupIndex = math.floor((row - 1) / rowsPerUniverse)
	return (col - 1) * pitch,
		(row - 1) * pitch + groupIndex * universeGap
end

-- Intersect a slot rectangle with the fixed roster viewport.
-- Returns an empty/inverted rectangle when the slot is completely outside.
function roster.clipRect(x, y, size, viewport)
	local x1 = math.max(viewport.x1, x)
	local y1 = math.max(viewport.y1, y)
	local x2 = math.min(viewport.x2, x + size)
	local y2 = math.min(viewport.y2, y + size)
	return x1, y1, x2, y2
end

return roster
