# Individual roster slots — Ikemen GO

## What the editor exports

Each entry in `universeGroups` can contain a `slotLayout` array:

```lua
universeGroups = {
    {
        name = 'UNIVERSO 1',
        x = 0, y = 0, -- deslocamento livre em relação à posição base
        slots = 2,
        slotLayout = {
            {character = 1, col = 1, row = 1},
            {character = 8, col = 2, row = 1},
        },
    },
}
```

- `character`: 1-based position of the cell in the character list loaded from `select.def`.
- `col`: visual column inside this universe.
- `row`: visual row inside this universe.
- `slots`: number of configured entries. It is retained for compatibility with the earlier editor format.

Character indices must be unique across all universes. Two slots in the same universe cannot occupy the same column and row. Empty positions are allowed. The editor supports up to 30 universes, 30 columns and 30 local rows per universe. Its slot controls can swap the visual positions of any two slots in the selected universe.

Removing a slot from the editor removes it from the roster display; it does not delete or rewrite its entry in `select.def`. Reordering universes changes their visual order but does not change the character indices. Moving a universe changes only its `x`/`y` offset; the slots retain their positions relative to that universe.

## Runtime behaviour

The updated `start.lua` reads `slotLayout`, creates a display grid in the requested positions and keeps each original `select.def` cell attached to its character index. Empty grid positions are represented by empty cells. Cursor navigation, mouse selection, slot cycling, portrait clipping and wheel scrolling continue to use the resulting display grid.

Universes share a common row-block height, calculated from the greatest local row used by any universe. This preserves a consistent gap between universes while allowing each universe to contain a different number of slots.

For compatibility, layouts without `slotLayout` continue to use the previous uniform row-major arrangement.

## Files to apply to the modified game build

Copy these files from this repository into the corresponding locations in the modified Ikemen GO build:

1. `start.lua` → the game's active `external/script/start.lua` (or the matching source location used by that build).
2. `roster.lua` → the location where the runtime can load `require('roster')` / `dofile('roster.lua')`.
3. `data/ikemen1/roster-layout.lua` → `data/ikemen1/roster-layout.lua` in the game.

Keep the existing modified build that already has the independent selection panel and working scroll. Do not apply these changes to the immutable original baseline run/commit.

The editor page is `editor-roster-layout.html`. Export its Lua file to replace the game's `data/ikemen1/roster-layout.lua`.

## Important

This repository change does not edit `select.def`, `system.def`, or the original screenpack. The default checked-in layout maps the first 175 `select.def` cells to five universes of 35 slots each. If the character list has fewer than 175 cells, out-of-range indices are ignored by the runtime.
