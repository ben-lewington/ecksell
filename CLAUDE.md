# Ecksell: Relocatable, Strongly-Typed Spreadsheet PoC

## Overview

Ecksell is a spreadsheet tool with a fundamentally different data model than Excel. Instead of a flat grid of cells, data objects are **relocatable** and **strongly typed**, existing as distinct store primitives that can span multiple cells.

The goal is to build a feature-complete PoC in Python (tkinter) that can later be ported to Zig.

## Current Status

### Core Features Implemented

#### Store Primitives (from `src/main.zig`)
- **CELL**: Single scalar value (int1-128, float32-128, uuid, date32/64, varbinary)
- **VRANGE**: Vertical range (column of values with optional symbol annotation)
- **HRANGE**: Horizontal range (schema/row type definition)
- **DCELLS**: Diagonal cell pattern (placeholder for future table detection)
- **TBL**: Table (columnar format, placeholder)

#### Data Model
- `StoreItem` dataclass with:
  - `row`, `col` (top-left position)
  - `primitive` (the type)
  - `value` (the actual data)
  - `cell_type` (Arrow scalar type for schema cells)
  - `symbol` (VRANGE identifier for formula lookups)
  - `field_names` (VRANGE: row_offset→name, HRANGE: field_key→custom_name)

#### Annotations
- **VRANGE**: Can have a symbol name and individual element names
  - Symbol appears at top of range root: `[my_range]`
  - Field names appear inline left of each element: `<morning> 25`

- **HRANGE**: Can have a schema name and per-field customizations
  - Symbol acts as the schema name (appears at top of root): `[person]`
  - Each field has its own primitive type (stored in value dict): `<name> string`
  - Field names customizable per column: `<user_name> string`

- **CELL**: No annotations (scalar primitives only)

#### UI Features
- Grid-based spreadsheet interface (15×8 default)
- Cell selection with arrow key navigation
- Alphanumeric key binding to activate input
- Enter/Tab navigation (Enter moves down, Tab moves right)
- Multi-cell item rendering with proper color coding
- Live input mirroring to cells during typing
- Annotation fields (Symbol, Cell Type, Field Name, Apply button)

#### Range Detection (Partial)
- `_detect_vrange()`: Detects consecutive vertical cells → VRANGE
- `_detect_hrange()`: Detects consecutive horizontal cells → HRANGE
- `_detect_dcells()`: Detects diagonal pattern (incomplete)

### Architecture

```
pyimpl/
├── spreadsheet.py          # Main tkinter GUI + data model
├── test_spreadsheet.py     # 21 unit tests (all passing)
├── pyproject.toml          # Python package config
├── shell.nix               # Nix development environment
└── .venv/                  # Virtual environment
```

### Data Flow

1. **Input**: User types in grid → key binding captures → `_on_key_press()`
2. **Live Update**: `_on_value_change()` updates item, preserving existing annotations
3. **Commit**: Enter/Tab triggers `_set_cell()` which creates/updates StoreItem
4. **Selection**: `_select_cell()` finds root item, loads annotations into UI fields
5. **Annotation**: User edits Symbol/Field Name → `_apply_annotation()` stores it
6. **Display**: `_refresh_grid()` iterates items, calls `get_cell_content()` for rendering

## Ways of Working

### Running the Application

```bash
cd /home/ben/prog/ecksell/pyimpl
nix-shell                    # Enters dev environment, activates .venv
python -m spreadsheet        # Runs the GUI
```

### Running Tests

```bash
cd /home/ben/prog/ecksell/pyimpl
nix-shell --run "python -m pytest test_spreadsheet.py -v"
```

### Test Organization

Tests are **headless** (no tkinter) and focus on the data model:

- **TestStoreItemHRange** (5 tests): HRANGE creation, persistence, display
- **TestStoreItemVRange** (4 tests): VRANGE creation, symbol, field names, display
- **TestStoreItemCell** (1 test): CELL primitives
- **TestAnnotationWorkflow** (2 tests): Full workflows for symbols and schemas
- **TestGUIWorkflow** (3 tests): GUI interaction patterns
- **TestHeadlessAnnotationJourney** (5 tests): End-to-end journeys, edge cases

Run `pytest test_spreadsheet.py --collect-only -q` to see all 21 tests.

### Adding New Tests

Tests should:
1. Create StoreItem objects with realistic data
2. Simulate user actions (setting annotations, selecting cells)
3. Verify persistence by checking `field_names` dict, calling `get_cell_content()`, etc.
4. Not use tkinter or GUI elements (stay headless)

## Known Issues & Gotchas

### Fixed During Development
- ✅ Symbol and field names were getting lost on each keystroke → Fixed by preserving existing items in `_on_value_change()`
- ✅ Grid/Pack conflict in tkinter → Switched to using `.pack()` for all annotation widgets
- ✅ Field names not displaying in VRANGE → Was only checking HRANGE, now both use field_names dict

### Current Limitations
- Range detection is basic (consecutive cells only)
- DCELLS detection doesn't promote to table yet
- No formula engine (just UI for now)
- No persistence to disk
- No undo/redo
- Table display is placeholder only

## Design Notes

### Why field_names is a dict, not a list
- **VRANGE**: Indexed by row_offset (sparse - you can name row 0 and row 5 without naming row 3)
- **HRANGE**: Indexed by field_key string (maps schema fields to custom names)
- Using dict unifies both and allows optional annotations

### Why symbol replaces [vrange] at root
- Reduces visual clutter
- Symbol is the important identifier for formula lookups
- Primitive type is redundant since UI already color-codes it

### Why field names appear inline with content
- Keeps cells compact and prevents text clipping
- Layout: `[type]` on top, `<name> value` on bottom
- Matches spreadsheet conventions (column headers left-aligned)

## Ultimate Goal

Build a feature-complete PoC that demonstrates:
1. Relocatable data objects (not flat cells)
2. Strong typing with Arrow scalar types
3. Rich annotations (symbols, field names, types)
4. Range detection and automatic promotion
5. Formula engine hooks (TBC)

Once stable, port the core data model and logic to **Zig** for performance and safety.

## Next Steps (Stub TODO)

- [ ] Implement table/DCELLS promotion
- [ ] Add formula engine skeleton
- [ ] Implement persistence (JSON export?)
- [ ] Add copy/paste for ranges
- [ ] Implement proper range detection algorithm
- [ ] Add undo/redo
- [ ] Performance testing with large datasets
- [ ] Create Zig port plan
- [ ] (Add your outstanding tasks here)

## References

### Files
- Main implementation: `pyimpl/spreadsheet.py`
- Tests: `pyimpl/test_spreadsheet.py`
- Type definitions: `src/main.zig` (reference for Arrow types)

### Key Functions
- `StoreItem.get_cell_content(row_offset, col_offset)` → renders a single cell
- `StoreItem.get_height()` / `get_width()` → multi-cell item dimensions
- `Spreadsheet._refresh_grid()` → re-renders entire spreadsheet
- `Spreadsheet._apply_annotation()` → commits annotation from UI to data model

## Contacts & Context

Built as a PoC for a strongly-typed spreadsheet concept. The Python implementation uses tkinter for rapid iteration before eventual Zig port.