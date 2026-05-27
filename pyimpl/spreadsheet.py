"""
Rough tkinter PoC for relocatable, strongly-typed spreadsheet tool.
Adheres to the ecksell type model: cell, vrange, hrange, dcells, tbl.
Ranges are auto-detected by filling adjacent cells.
"""

import tkinter as tk
from tkinter import ttk, messagebox
from typing import Any, Optional
from dataclasses import dataclass, field
from enum import Enum


class CellType(Enum):
    """Primitive cell value types (Arrow-like scalars)."""
    INT1 = "int1"
    INT8 = "int8"
    INT16 = "int16"
    INT32 = "int32"
    INT64 = "int64"
    INT128 = "int128"
    UUID = "uuid"
    DATE32 = "date32"
    DATE64 = "date64"
    FLOAT32 = "float32"
    FLOAT64 = "float64"
    FLOAT128 = "float128"
    VARBINARY = "varbinary"


class StorePrimitive(Enum):
    """Store primitives: single cells, ranges, tables, or diagonal patterns."""
    CELL = "cell"           # Single value
    VRANGE = "vrange"       # Vertical range (column), optional symbol annotation
    HRANGE = "hrange"       # Horizontal range (row), annotated with type (schema)
    DCELLS = "dcells"       # Diagonal pattern: can promote to hrange or vrange
    TBL = "tbl"             # Table in columnar format


@dataclass
class StoreItem:
    """A store item with strong type and location."""
    row: int
    col: int
    primitive: StorePrimitive
    value: Any = None
    cell_type: Optional[CellType] = None

    # Annotations
    symbol: Optional[str] = None  # VRANGE/HRANGE: symbol name (range/schema name for formula lookup)
    field_names: Optional[dict] = None  # VRANGE: row_offset -> name, HRANGE: field_key -> custom_name

    def get_height(self) -> int:
        """Get the height in rows for this item."""
        if self.primitive == StorePrimitive.CELL:
            return 1
        elif self.primitive == StorePrimitive.VRANGE:
            return len(self.value) if isinstance(self.value, list) else 1
        elif self.primitive == StorePrimitive.HRANGE:
            return 1
        elif self.primitive == StorePrimitive.DCELLS:
            return 2
        elif self.primitive == StorePrimitive.TBL:
            return len(self.value) if isinstance(self.value, list) else 1
        return 1

    def get_width(self) -> int:
        """Get the width in columns for this item."""
        if self.primitive == StorePrimitive.CELL:
            return 1
        elif self.primitive == StorePrimitive.VRANGE:
            return 1
        elif self.primitive == StorePrimitive.HRANGE:
            return len(self.value) if isinstance(self.value, dict) else 1
        elif self.primitive == StorePrimitive.DCELLS:
            return 2
        elif self.primitive == StorePrimitive.TBL:
            # Assume table is as wide as it has columns
            if isinstance(self.value, list) and len(self.value) > 0:
                return len(self.value[0]) if isinstance(self.value[0], dict) else 1
            return 1
        return 1

    def get_cell_content(self, row_offset: int, col_offset: int) -> tuple[str, str, str]:
        """Get the content for a specific cell within this item.

        Returns: (content, top_label, left_label) where:
        - content: the main cell value
        - top_label: annotation at the top (primitive type or symbol)
        - left_label: annotation on the left (symbol/field name)
        """
        is_root = (row_offset == 0 and col_offset == 0)
        top_label = ""
        left_label = ""

        # Set top_label only for non-CELL primitives
        if self.primitive != StorePrimitive.CELL and is_root:
            top_label = self.primitive.value

        if self.primitive == StorePrimitive.CELL:
            return (str(self.value) if self.value is not None else "", top_label, left_label)

        elif self.primitive == StorePrimitive.VRANGE:
            vals = self.value if isinstance(self.value, list) else [self.value]
            if row_offset < len(vals):
                val_text = str(vals[row_offset]) if vals[row_offset] is not None else ""
                # Symbol annotation replaces primitive type at top for root
                if is_root and self.symbol:
                    top_label = self.symbol
                # Field name annotation on left for each element
                if self.field_names and row_offset in self.field_names:
                    left_label = self.field_names[row_offset]
                return (val_text, top_label, left_label)
            return ("", top_label, left_label)

        elif self.primitive == StorePrimitive.HRANGE:
            schema = self.value if isinstance(self.value, dict) else {}
            # Get fields in order (dict maintains insertion order in Python 3.7+)
            field_items = list(schema.items())
            if col_offset < len(field_items):
                field_key, field_type = field_items[col_offset]
                # Symbol replaces primitive type at root for HRANGE
                if is_root and self.symbol:
                    top_label = self.symbol
                # Check if this field has a custom name annotation by field key
                custom_name = self.field_names.get(field_key) if self.field_names else None
                display_name = custom_name if custom_name else field_key
                # Each field has its own type (stored in value dict)
                cell_type_str = field_type
                # Show field name on left for all cells in the range
                left_label = display_name
                return (cell_type_str, top_label, left_label)
            return ("", top_label, left_label)

        elif self.primitive == StorePrimitive.DCELLS:
            # Diagonal pattern: (0,0) and (1,1) have content, others empty
            if (row_offset == 0 and col_offset == 0) or (row_offset == 1 and col_offset == 1):
                return (str(self.value) if self.value is not None else "X", top_label, left_label)
            return ("", top_label, left_label)

        elif self.primitive == StorePrimitive.TBL:
            rows = self.value if isinstance(self.value, list) else []
            if row_offset < len(rows):
                row_data = rows[row_offset]
                if isinstance(row_data, dict):
                    items = list(row_data.items())
                    if col_offset < len(items):
                        key, val = items[col_offset]
                        return (f"{val}", top_label, key)
            return ("", top_label, left_label)

        return ("", top_label, left_label)

    def __str__(self) -> str:
        if self.value is None:
            return ""
        if self.primitive == StorePrimitive.CELL:
            return str(self.value)
        elif self.primitive == StorePrimitive.VRANGE:
            vals = self.value if isinstance(self.value, list) else [self.value]
            return f"v[{len(vals)}]"
        elif self.primitive == StorePrimitive.HRANGE:
            # Schema: dict of field -> type
            fields = list(self.value.keys()) if isinstance(self.value, dict) else []
            return f"h[{', '.join(fields)}]"
        elif self.primitive == StorePrimitive.DCELLS:
            return "dcells"
        elif self.primitive == StorePrimitive.TBL:
            rows = self.value if isinstance(self.value, list) else []
            return f"tbl[{len(rows)}]"
        return str(self.value)


class Spreadsheet(tk.Tk):
    def __init__(self, rows: int = 10, cols: int = 10):
        super().__init__()
        self.title("ecksell - Typed Spreadsheet PoC")
        self.geometry("1000x600")

        self.rows = rows
        self.cols = cols
        self.items: dict[tuple[int, int], StoreItem] = {}
        self.selected_cell: Optional[tuple[int, int]] = (0, 0)  # Start at A1
        self.current_field_key: Optional[str] = None  # For HRANGE field editing

        self._create_widgets()
        self._build_grid()
        self._setup_keybindings()

        # Select A1 on startup
        self._select_cell(0, 0)

    def _create_widgets(self) -> None:
        """Create the main UI components."""
        # Top bar with cell info and input
        top_frame = ttk.Frame(self)
        top_frame.pack(fill=tk.X, padx=5, pady=5)

        ttk.Label(top_frame, text="Cell:").pack(side=tk.LEFT, padx=5)
        self.cell_label = ttk.Label(top_frame, text="None", width=10)
        self.cell_label.pack(side=tk.LEFT, padx=5)

        ttk.Label(top_frame, text="Value:").pack(side=tk.LEFT, padx=5)
        self.value_entry = ttk.Entry(top_frame, width=40)
        self.value_entry.pack(side=tk.LEFT, padx=5, fill=tk.X, expand=True)
        self.value_entry.bind('<KeyRelease>', self._on_value_change)
        self.value_entry.bind('<Return>', self._on_enter)
        self.value_entry.bind('<Tab>', self._on_tab)

        ttk.Label(top_frame, text="Primitive:").pack(side=tk.LEFT, padx=5)
        self.primitive_var = tk.StringVar(value=StorePrimitive.CELL.value)
        primitive_combo = ttk.Combobox(
            top_frame,
            textvariable=self.primitive_var,
            values=[t.value for t in StorePrimitive],
            state="readonly",
            width=10
        )
        primitive_combo.pack(side=tk.LEFT, padx=5)

        ttk.Button(top_frame, text="Set", command=self._set_cell).pack(side=tk.LEFT, padx=5)
        ttk.Button(top_frame, text="Clear", command=self._clear_cell).pack(side=tk.LEFT, padx=5)
        ttk.Button(top_frame, text="Detect Ranges", command=self._detect_ranges).pack(side=tk.LEFT, padx=5)

        # Annotation frame
        annot_frame = ttk.Frame(self)
        annot_frame.pack(fill=tk.X, padx=5, pady=5)

        ttk.Label(annot_frame, text="Symbol:").pack(side=tk.LEFT, padx=5)
        self.symbol_entry = ttk.Entry(annot_frame, width=15)
        self.symbol_entry.pack(side=tk.LEFT, padx=5)
        self.symbol_entry.bind('<Return>', lambda e: self._apply_annotation())

        ttk.Label(annot_frame, text="Cell Type:").pack(side=tk.LEFT, padx=5)
        self.cell_type_var = tk.StringVar(value="")
        cell_type_combo = ttk.Combobox(
            annot_frame,
            textvariable=self.cell_type_var,
            values=[""] + [t.value for t in CellType],
            state="readonly",
            width=12
        )
        cell_type_combo.pack(side=tk.LEFT, padx=5)
        cell_type_combo.bind('<<ComboboxSelected>>', lambda e: self._apply_annotation())

        ttk.Label(annot_frame, text="Field Name:").pack(side=tk.LEFT, padx=5)
        self.field_name_entry = ttk.Entry(annot_frame, width=15)
        self.field_name_entry.pack(side=tk.LEFT, padx=5)
        self.field_name_entry.bind('<Return>', lambda e: self._apply_annotation())

        ttk.Button(annot_frame, text="Apply", command=self._apply_annotation).pack(side=tk.LEFT, padx=5)

        # Grid frame with scrollbars
        grid_frame = ttk.Frame(self)
        grid_frame.pack(fill=tk.BOTH, expand=True, padx=5, pady=5)

        vscroll = ttk.Scrollbar(grid_frame, orient=tk.VERTICAL)
        hscroll = ttk.Scrollbar(grid_frame, orient=tk.HORIZONTAL)

        self.canvas = tk.Canvas(
            grid_frame,
            bg="white",
            yscrollcommand=vscroll.set,
            xscrollcommand=hscroll.set
        )

        vscroll.config(command=self.canvas.yview)
        hscroll.config(command=self.canvas.xview)

        self.grid_frame = ttk.Frame(self.canvas, relief=tk.SUNKEN)
        self.grid_window = self.canvas.create_window(0, 0, window=self.grid_frame, anchor="nw")

        vscroll.pack(side=tk.RIGHT, fill=tk.Y)
        hscroll.pack(side=tk.BOTTOM, fill=tk.X)
        self.canvas.pack(fill=tk.BOTH, expand=True)

        # Status bar
        self.status_var = tk.StringVar(value="Ready")
        status_bar = ttk.Label(self, textvariable=self.status_var, relief=tk.SUNKEN)
        status_bar.pack(fill=tk.X, side=tk.BOTTOM)

    def _build_grid(self) -> None:
        """Create the cell grid UI."""
        # Clear existing cells
        for widget in self.grid_frame.winfo_children():
            widget.destroy()

        self.cell_buttons: dict[tuple[int, int], tk.Button] = {}

        # Create column headers
        for col in range(self.cols):
            label = tk.Label(
                self.grid_frame,
                text=f"{chr(65 + col)}",
                bg="#e0e0e0",
                width=12,
                height=1,
                relief=tk.RAISED
            )
            label.grid(row=0, column=col + 1, sticky="nsew")

        # Create row headers and cells
        for row in range(self.rows):
            # Row header
            label = tk.Label(
                self.grid_frame,
                text=str(row + 1),
                bg="#e0e0e0",
                width=3,
                height=1,
                relief=tk.RAISED
            )
            label.grid(row=row + 1, column=0, sticky="nsew")

            # Cells
            for col in range(self.cols):
                cell = tk.Button(
                    self.grid_frame,
                    text="",
                    width=12,
                    height=2,
                    bg="white",
                    relief=tk.RAISED,
                    command=lambda r=row, c=col: self._select_cell(r, c)
                )
                cell.grid(row=row + 1, column=col + 1, sticky="nsew", padx=1, pady=1)
                self.cell_buttons[(row, col)] = cell

        self._refresh_grid()

    def _setup_keybindings(self) -> None:
        """Set up global keyboard bindings for navigation and input."""
        # Arrow keys for navigation
        self.bind('<Up>', self._on_arrow_up)
        self.bind('<Down>', self._on_arrow_down)
        self.bind('<Left>', self._on_arrow_left)
        self.bind('<Right>', self._on_arrow_right)

        # Alphanumeric keys to start editing
        self.bind('<Key>', self._on_key_press)

    def _on_arrow_up(self, event) -> None:
        """Navigate up one row."""
        if self.selected_cell:
            row, col = self.selected_cell
            if row > 0:
                self._select_cell(row - 1, col)

    def _on_arrow_down(self, event) -> None:
        """Navigate down one row."""
        if self.selected_cell:
            row, col = self.selected_cell
            if row < self.rows - 1:
                self._select_cell(row + 1, col)

    def _on_arrow_left(self, event) -> None:
        """Navigate left one column."""
        if self.selected_cell:
            row, col = self.selected_cell
            if col > 0:
                self._select_cell(row, col - 1)

    def _on_arrow_right(self, event) -> None:
        """Navigate right one column."""
        if self.selected_cell:
            row, col = self.selected_cell
            if col < self.cols - 1:
                self._select_cell(row, col + 1)

    def _on_key_press(self, event) -> None:
        """Handle alphanumeric key presses to start editing."""
        # If ANY entry widget already has focus, let it handle the keystroke normally
        focused = self.focus_get()
        if isinstance(focused, tk.Entry) or isinstance(focused, ttk.Entry) or isinstance(focused, ttk.Combobox):
            return

        # Ignore special keys and arrow keys
        if event.keysym in ('Up', 'Down', 'Left', 'Right', 'Return', 'Tab', 'BackSpace', 'Delete', 'Escape'):
            return

        # Start editing on alphanumeric key press
        if event.char and event.char.isprintable() and event.char not in ('\t', '\r'):
            # Clear previous input and start fresh
            self.value_entry.delete(0, tk.END)
            self.value_entry.insert(0, event.char)
            self.value_entry.focus()

    def _refresh_grid(self) -> None:
        """Update all cell displays, rendering items across their full size."""
        # First, identify which cells are occupied by items
        occupied: dict[tuple[int, int], tuple[int, int]] = {}  # Maps cell -> (root_row, root_col)

        for (root_row, root_col), item in self.items.items():
            height = item.get_height()
            width = item.get_width()
            for r in range(root_row, root_row + height):
                for c in range(root_col, root_col + width):
                    if r < self.rows and c < self.cols:
                        occupied[(r, c)] = (root_row, root_col)

        # Now render cells
        colors = {
            StorePrimitive.CELL: "#ffffcc",
            StorePrimitive.VRANGE: "#ffcccc",
            StorePrimitive.HRANGE: "#ccffcc",
            StorePrimitive.DCELLS: "#ccccff",
            StorePrimitive.TBL: "#ffccff",
        }

        for (row, col), button in self.cell_buttons.items():
            if (row, col) in occupied:
                root_row, root_col = occupied[(row, col)]
                item = self.items[(root_row, root_col)]

                # Calculate offset within the item
                row_offset = row - root_row
                col_offset = col - root_col

                # Get content for this cell position
                content, top_label, left_label = item.get_cell_content(row_offset, col_offset)

                # Format text: top label on first line, then left_label + content on second line
                text_parts = []
                if top_label:
                    text_parts.append(f"[{top_label}]")

                # Put left_label and content on same line
                bottom_line = ""
                if left_label:
                    bottom_line = f"<{left_label}> "
                if content:
                    bottom_line += content

                if bottom_line:
                    text_parts.append(bottom_line)

                text = "\n".join(text_parts) if text_parts else ""
                button.config(text=text, bg=colors.get(item.primitive, "#ffffcc"), state=tk.NORMAL)
            else:
                button.config(text="", bg="white", state=tk.NORMAL)

    def _select_cell(self, row: int, col: int) -> None:
        """Select a cell and load its value into the editor."""
        # Find root item if clicking on a multi-cell item
        root_item = None
        actual_row, actual_col = row, col
        col_offset_in_item = 0  # Track position within HRANGE
        row_offset_in_item = 0  # Track position within VRANGE

        # Check if this cell is part of a larger item
        for (r, c), item in self.items.items():
            height = item.get_height()
            width = item.get_width()
            if r <= row < r + height and c <= col < c + width:
                root_item = item
                actual_row, actual_col = r, c
                col_offset_in_item = col - c  # Column offset within the item
                row_offset_in_item = row - r  # Row offset within the item
                break

        self.selected_cell = (actual_row, actual_col)
        self.cell_label.config(text=f"{chr(65 + actual_col)}{actual_row + 1}")

        if root_item:
            self.value_entry.delete(0, tk.END)
            if isinstance(root_item.value, (list, dict)):
                self.value_entry.insert(0, str(root_item.value))
            else:
                self.value_entry.insert(0, str(root_item.value))

            self.primitive_var.set(root_item.primitive.value)

            # Load annotations
            self.symbol_entry.delete(0, tk.END)
            self.symbol_entry.config(state=tk.NORMAL)
            self.field_name_entry.delete(0, tk.END)
            self.field_name_entry.config(state=tk.NORMAL)
            self.cell_type_var.set("")

            # Load symbol annotation (now applies to VRANGE and HRANGE)
            if root_item.primitive in (StorePrimitive.VRANGE, StorePrimitive.HRANGE):
                if root_item.symbol:
                    self.symbol_entry.insert(0, root_item.symbol)
                self.symbol_entry.config(state=tk.NORMAL)
            else:
                # For other primitives, disable symbol
                self.symbol_entry.config(state=tk.DISABLED)

            # Load field name annotation based on primitive type
            if root_item.primitive == StorePrimitive.VRANGE:
                # For VRANGE, field_names are indexed by row offset
                if root_item.field_names is None:
                    root_item.field_names = {}

                # Get the field name for this row offset
                display_name = root_item.field_names.get(row_offset_in_item, "")
                if display_name:
                    self.field_name_entry.insert(0, display_name)

                # Store the current row offset for apply_annotation
                self.current_field_key = row_offset_in_item
            elif root_item.primitive == StorePrimitive.HRANGE:
                # Ensure field_names is initialized
                if root_item.field_names is None:
                    root_item.field_names = {}

                # Get field names and types from schema
                schema = root_item.value if isinstance(root_item.value, dict) else {}
                field_items = list(schema.items())
                if col_offset_in_item < len(field_items):
                    field_key, field_type = field_items[col_offset_in_item]
                    # Check for custom annotation first (by field key)
                    display_name = root_item.field_names.get(field_key, field_key)
                    self.field_name_entry.insert(0, display_name)

                    # Load the field's current type in the Cell Type dropdown
                    self.cell_type_var.set(field_type if field_type else "")

                    # Store the current field key for apply_annotation
                    self.current_field_key = field_key
                else:
                    self.current_field_key = None
            else:
                self.current_field_key = None
        else:
            self.value_entry.delete(0, tk.END)
            self.primitive_var.set(StorePrimitive.CELL.value)
            self.symbol_entry.delete(0, tk.END)
            self.cell_type_var.set("")
            self.field_name_entry.delete(0, tk.END)
            self.current_field_key = None

        self._highlight_selection()

    def _highlight_selection(self) -> None:
        """Highlight the selected cell."""
        for (row, col), button in self.cell_buttons.items():
            if self.selected_cell == (row, col):
                button.config(relief=tk.SUNKEN, bg="#00ff00")
            else:
                self._refresh_grid()  # Re-apply colors

    def _on_value_change(self, event) -> None:
        """Mirror the input value to the selected cell in real-time."""
        if not self.selected_cell:
            return

        row, col = self.selected_cell
        value_str = self.value_entry.get().strip()

        if not value_str:
            # Clear the cell if input is empty
            if (row, col) in self.items:
                del self.items[(row, col)]
        else:
            # Create a temporary item for preview (don't commit yet)
            primitive = StorePrimitive(self.primitive_var.get())
            try:
                if primitive == StorePrimitive.CELL:
                    try:
                        value = float(value_str) if '.' in value_str else int(value_str)
                    except ValueError:
                        value = value_str
                elif primitive == StorePrimitive.VRANGE:
                    value = [v.strip() for v in value_str.split(",")]
                elif primitive == StorePrimitive.HRANGE:
                    pairs = value_str.split(",")
                    value = {pair.split(":")[0].strip(): pair.split(":")[1].strip() for pair in pairs}
                elif primitive == StorePrimitive.DCELLS:
                    value = None
                elif primitive == StorePrimitive.TBL:
                    value = []

                # Preserve existing item if it exists (to keep annotations)
                if (row, col) in self.items and self.items[(row, col)].primitive == primitive:
                    item = self.items[(row, col)]
                    item.value = value  # Just update value, keep annotations
                else:
                    # Create new item
                    item = StoreItem(row=row, col=col, primitive=primitive, value=value)
                    # Initialize field_names dict for HRANGE
                    if primitive == StorePrimitive.HRANGE:
                        item.field_names = {}
                    self.items[(row, col)] = item
            except Exception:
                pass  # Ignore parse errors during typing

        self._refresh_grid()

    def _on_enter(self, event) -> None:
        """Set cell and move down one row."""
        self._set_cell()  # Commit the current value

        if self.selected_cell:
            row, col = self.selected_cell
            next_row = row + 1
            if next_row < self.rows:
                self._select_cell(next_row, col)
                self.value_entry.focus()

        return "break"  # Prevent the entry widget from processing Enter

    def _on_tab(self, event) -> None:
        """Set cell and move right one column."""
        self._set_cell()  # Commit the current value

        if self.selected_cell:
            row, col = self.selected_cell
            next_col = col + 1
            if next_col < self.cols:
                self._select_cell(row, next_col)
                self.value_entry.focus()

        return "break"  # Prevent the entry widget from processing Tab

    def _apply_annotation(self) -> None:
        """Apply symbol/name, cell type, and field name annotations to the selected item."""
        if not self.selected_cell:
            messagebox.showwarning("No Selection", "Please select a cell first")
            return

        row, col = self.selected_cell
        if (row, col) not in self.items:
            messagebox.showwarning("No Item", "Item does not exist at this cell")
            return

        item = self.items[(row, col)]
        symbol_str = self.symbol_entry.get().strip()
        cell_type_str = self.cell_type_var.get().strip()
        field_name_str = self.field_name_entry.get().strip()

        # DEBUG
        debug_info = (
            f"\n_apply_annotation DEBUG:\n"
            f"  item: {item.primitive.value} at {(row, col)}\n"
            f"  symbol_str: {symbol_str!r}\n"
            f"  cell_type_str: {cell_type_str!r}\n"
            f"  field_name_str: {field_name_str!r}\n"
            f"  current_field_key: {self.current_field_key!r}\n"
            f"  field_names (before): {item.field_names!r}\n"
        )
        print(debug_info)

        # Apply symbol annotation for VRANGE
        if item.primitive == StorePrimitive.VRANGE:
            item.symbol = symbol_str if symbol_str else None

            # Apply field name annotation for VRANGE (indexed by row offset)
            if self.current_field_key is not None and field_name_str:
                if item.field_names is None:
                    item.field_names = {}
                item.field_names[self.current_field_key] = field_name_str
                print(f"  APPLIED VRANGE: field_names[{self.current_field_key}] = {field_name_str!r}")
            else:
                print(f"  SKIPPED VRANGE: current_field_key={self.current_field_key!r}, field_name_str={field_name_str!r}")

        # Apply annotation for HRANGE
        if item.primitive == StorePrimitive.HRANGE:
            # Apply symbol as schema name
            item.symbol = symbol_str if symbol_str else None

            # Apply cell type annotation to individual field in the schema
            if cell_type_str and self.current_field_key:
                # Update the field's type in the value dict
                if isinstance(item.value, dict):
                    item.value[self.current_field_key] = cell_type_str
                    print(f"  APPLIED HRANGE: value[{self.current_field_key!r}] = {cell_type_str!r}")

            # Apply field name annotation for HRANGE (indexed by field key)
            if self.current_field_key and field_name_str:
                if item.field_names is None:
                    item.field_names = {}
                item.field_names[self.current_field_key] = field_name_str
                print(f"  APPLIED HRANGE: field_names[{self.current_field_key!r}] = {field_name_str!r}")
            else:
                print(f"  SKIPPED HRANGE: current_field_key={self.current_field_key!r}, field_name_str={field_name_str!r}")

        # Symbol field is now enabled for both VRANGE and HRANGE
        # Disable for other primitives
        if item.primitive not in (StorePrimitive.VRANGE, StorePrimitive.HRANGE):
            self.symbol_entry.config(state=tk.DISABLED)
        else:
            self.symbol_entry.config(state=tk.NORMAL)

        # Debug: show what's stored
        debug_msg = f"Applied: {symbol_str or cell_type_str or field_name_str or 'none'}"
        if item.primitive == StorePrimitive.HRANGE and item.field_names:
            debug_msg += f" | field_names: {item.field_names}"
        self.status_var.set(debug_msg)
        self._refresh_grid()

    def _set_cell(self) -> None:
        """Set the selected cell's value."""
        if not self.selected_cell:
            messagebox.showwarning("No Selection", "Please select a cell first")
            return

        row, col = self.selected_cell
        value_str = self.value_entry.get().strip()
        primitive = StorePrimitive(self.primitive_var.get())

        if not value_str:
            self._clear_cell()
            return

        try:
            # Parse value based on primitive type
            if primitive == StorePrimitive.CELL:
                # Try to parse as number, else keep as string
                try:
                    value = float(value_str) if '.' in value_str else int(value_str)
                except ValueError:
                    value = value_str

            elif primitive == StorePrimitive.VRANGE:
                # Vertical range: comma-separated values
                value = [v.strip() for v in value_str.split(",")]

            elif primitive == StorePrimitive.HRANGE:
                # Horizontal range (schema): key:type pairs
                pairs = value_str.split(",")
                value = {pair.split(":")[0].strip(): pair.split(":")[1].strip() for pair in pairs}

            elif primitive == StorePrimitive.DCELLS:
                # Diagonal cells pattern
                value = None

            elif primitive == StorePrimitive.TBL:
                # Table: for now, just store empty
                value = []

            item = StoreItem(row=row, col=col, primitive=primitive, value=value)
            # Initialize field_names dict for HRANGE
            if primitive == StorePrimitive.HRANGE:
                item.field_names = {}
            self.items[(row, col)] = item

            self.status_var.set(f"Set {chr(65 + col)}{row + 1} = {str(item)}")
            self._refresh_grid()
            self._highlight_selection()

        except Exception as e:
            messagebox.showerror("Error", f"Failed to set item: {str(e)}")

    def _clear_cell(self) -> None:
        """Clear the selected cell."""
        if not self.selected_cell:
            return

        row, col = self.selected_cell
        if (row, col) in self.items:
            del self.items[(row, col)]

        self.value_entry.delete(0, tk.END)
        self.status_var.set(f"Cleared {chr(65 + col)}{row + 1}")
        self._refresh_grid()
        self._highlight_selection()

    def _detect_ranges(self) -> None:
        """Detect ranges from adjacent filled cells and promote them."""
        self._detect_vrange()
        self._detect_hrange()
        self._detect_dcells()
        self.status_var.set("Range detection complete")
        self._refresh_grid()

    def _detect_vrange(self) -> None:
        """Detect vertical ranges (consecutive cells in same column)."""
        for col in range(self.cols):
            row = 0
            while row < self.rows:
                if (row, col) in self.items:
                    # Found start of potential vrange
                    start_row = row
                    values = []
                    while row < self.rows and (row, col) in self.items:
                        values.append(self.items[(row, col)].value)
                        row += 1

                    # If more than 1 cell, promote to vrange
                    if len(values) > 1:
                        item = StoreItem(
                            row=start_row,
                            col=col,
                            primitive=StorePrimitive.VRANGE,
                            value=values
                        )
                        # Clear individual cells and set range at start
                        for r in range(start_row, start_row + len(values)):
                            if (r, col) in self.items:
                                del self.items[(r, col)]
                        self.items[(start_row, col)] = item
                else:
                    row += 1

    def _detect_hrange(self) -> None:
        """Detect horizontal ranges (consecutive cells in same row)."""
        for row in range(self.rows):
            col = 0
            while col < self.cols:
                if (row, col) in self.items:
                    # Found start of potential hrange
                    start_col = col
                    values = {}
                    while col < self.cols and (row, col) in self.items:
                        item = self.items[(row, col)]
                        if item.primitive == StorePrimitive.CELL:
                            values[chr(65 + col)] = str(item.value)
                        col += 1

                    # If more than 1 cell, promote to hrange (schema)
                    if len(values) > 1:
                        schema_item = StoreItem(
                            row=row,
                            col=start_col,
                            primitive=StorePrimitive.HRANGE,
                            value=values
                        )
                        # Clear individual cells and set range at start
                        for c in range(start_col, start_col + len(values)):
                            if (row, c) in self.items:
                                del self.items[(row, c)]
                        self.items[(row, start_col)] = schema_item
                else:
                    col += 1

    def _detect_dcells(self) -> None:
        """Detect diagonal cell patterns (empty/cell diagonal)."""
        # Check for pattern: (r,c)=cell, (r,c+1)=empty, (r+1,c)=empty, (r+1,c+1)=cell
        for row in range(self.rows - 1):
            for col in range(self.cols - 1):
                has_tl = (row, col) in self.items
                has_tr = (row, col + 1) in self.items
                has_bl = (row + 1, col) in self.items
                has_br = (row + 1, col + 1) in self.items

                # Diagonal pattern detected
                if has_tl and not has_tr and not has_bl and has_br:
                    item = StoreItem(
                        row=row,
                        col=col,
                        primitive=StorePrimitive.DCELLS,
                        value=None
                    )
                    self.items[(row, col)] = item


def main() -> None:
    """Entry point for the spreadsheet application."""
    app = Spreadsheet(rows=15, cols=8)
    app.mainloop()


if __name__ == "__main__":
    main()
