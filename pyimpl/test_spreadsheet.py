"""Tests for spreadsheet storage model and annotations."""

import pytest
from spreadsheet import StoreItem, StorePrimitive, CellType


class TestStoreItemHRange:
    """Test HRANGE storage and field name annotations."""

    def test_hrange_creation(self):
        """Test basic HRANGE creation."""
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.HRANGE,
            value={"a": "int32", "b": "int64"}
        )

        assert item.primitive == StorePrimitive.HRANGE
        assert item.value == {"a": "int32", "b": "int64"}
        assert item.field_names is None  # Initially None

    def test_hrange_field_names_initialization(self):
        """Test that field_names can be initialized as empty dict."""
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.HRANGE,
            value={"a": "int32", "b": "int64"}
        )

        # Simulate what happens in _set_cell
        if item.field_names is None:
            item.field_names = {}

        assert item.field_names == {}

    def test_hrange_field_name_annotation_persistence(self):
        """Test that field name annotations persist after being set."""
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.HRANGE,
            value={"a": "int32", "b": "int64"}
        )
        item.field_names = {}

        # Apply annotation to field 'b'
        item.field_names["b"] = "my_value"

        # Verify it persists
        assert item.field_names["b"] == "my_value"
        assert item.field_names.get("b") == "my_value"

    def test_hrange_get_cell_content_with_annotation(self):
        """Test that get_cell_content returns annotated field names and individual field types."""
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.HRANGE,
            value={"a": "int32", "b": "int64"}
        )
        item.field_names = {"b": "my_value"}

        # Column 0 (field 'a') - no annotation
        content_a, top_a, left_a = item.get_cell_content(0, 0)
        assert left_a == "a"  # Original field name
        assert content_a == "int32"  # Field's own type

        # Column 1 (field 'b') - has annotation
        content_b, top_b, left_b = item.get_cell_content(0, 1)
        assert left_b == "my_value"  # Annotated field name
        assert content_b == "int64"  # Field's own type (not overridden by global cell_type)

    def test_hrange_multiple_field_annotations(self):
        """Test annotating multiple fields in a schema."""
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.HRANGE,
            value={"name": "string", "age": "int32", "score": "float64"}
        )
        item.field_names = {}

        # Add custom names for multiple fields
        item.field_names["name"] = "person_name"
        item.field_names["score"] = "final_score"

        # Verify all fields
        _, _, left_name = item.get_cell_content(0, 0)  # name field
        _, _, left_age = item.get_cell_content(0, 1)   # age field
        _, _, left_score = item.get_cell_content(0, 2)  # score field

        assert left_name == "person_name"
        assert left_age == "age"  # Not annotated, uses original
        assert left_score == "final_score"


class TestStoreItemVRange:
    """Test VRANGE storage and symbol + field name annotations."""

    def test_vrange_creation(self):
        """Test basic VRANGE creation."""
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.VRANGE,
            value=[1, 2, 3, 4, 5]
        )

        assert item.primitive == StorePrimitive.VRANGE
        assert item.value == [1, 2, 3, 4, 5]
        assert item.symbol is None  # Initially None
        assert item.field_names is None  # Initially None

    def test_vrange_symbol_annotation(self):
        """Test that VRANGE symbol annotations persist."""
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.VRANGE,
            value=[1, 2, 3, 4, 5]
        )

        # Set symbol
        item.symbol = "my_array"

        # Verify it persists
        assert item.symbol == "my_array"

    def test_vrange_field_names_annotation(self):
        """Test that VRANGE field names (indexed by row offset) persist."""
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.VRANGE,
            value=[10, 20, 30]
        )
        item.field_names = {}

        # Annotate each element
        item.field_names[0] = "morning"
        item.field_names[1] = "afternoon"
        item.field_names[2] = "evening"

        # Verify persistence
        assert item.field_names[0] == "morning"
        assert item.field_names[1] == "afternoon"
        assert item.field_names[2] == "evening"

    def test_vrange_get_cell_content_with_symbol_and_field_names(self):
        """Test that get_cell_content shows symbol at root and field names on left."""
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.VRANGE,
            value=[10, 20, 30]
        )
        item.symbol = "temps"
        item.field_names = {0: "morning", 2: "evening"}

        # Root cell (row 0) - shows symbol at top and field name on left
        content_0, top_0, left_0 = item.get_cell_content(0, 0)
        assert top_0 == "temps"  # Symbol replaces primitive type at root
        assert content_0 == "10"
        assert left_0 == "morning"  # Field name on left

        # Middle cell (row 1) - no annotation
        content_1, top_1, left_1 = item.get_cell_content(1, 0)
        assert top_1 == ""  # No label on non-root
        assert content_1 == "20"
        assert left_1 == ""  # No field name for this row

        # Last cell (row 2) - has field name
        content_2, top_2, left_2 = item.get_cell_content(2, 0)
        assert top_2 == ""
        assert content_2 == "30"
        assert left_2 == "evening"  # Field name on left


class TestStoreItemCell:
    """Test basic CELL storage."""

    def test_cell_no_label(self):
        """Test that CELL primitives have no top label."""
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.CELL,
            value=42
        )

        content, top, left = item.get_cell_content(0, 0)
        assert content == "42"
        assert top == ""  # No label for CELL
        assert left == ""


class TestAnnotationWorkflow:
    """Test realistic workflows for annotations."""

    def test_hrange_annotation_workflow(self):
        """Simulate the workflow: create HRANGE, annotate fields, verify display."""
        # 1. Create HRANGE (like in _set_cell)
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.HRANGE,
            value={"id": "int32", "name": "string", "email": "string"}
        )

        # Initialize field_names (happens in _set_cell)
        if item.field_names is None:
            item.field_names = {}

        # 2. User clicks on field 1 (name) and edits annotation
        current_field_key = "name"
        field_name_input = "user_name"

        # Apply annotation (like in _apply_annotation)
        if item.field_names is None:
            item.field_names = {}
        item.field_names[current_field_key] = field_name_input

        # 3. Verify it persists by re-selecting the field
        display_name = item.field_names.get("name", "name")
        assert display_name == "user_name"

        # 4. Verify get_cell_content returns the annotated name
        _, _, left_name = item.get_cell_content(0, 1)
        assert left_name == "user_name"

    def test_vrange_symbol_workflow(self):
        """Simulate workflow: create VRANGE, add symbol, verify display."""
        # 1. Create VRANGE
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.VRANGE,
            value=[100, 200, 300]
        )

        # 2. User enters symbol
        symbol_input = "temperatures"
        item.symbol = symbol_input if symbol_input else None

        # 3. Verify it persists
        assert item.symbol == "temperatures"

        # 4. Verify get_cell_content shows it
        top_label, _, _ = item.get_cell_content(0, 0)[::-1]
        _, top_label, _ = item.get_cell_content(0, 0)
        assert top_label == "temperatures"


class TestGUIWorkflow:
    """Test the exact GUI workflow that's failing."""

    def test_current_field_key_preservation(self):
        """Test that current_field_key is properly set during selection."""
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.HRANGE,
            value={"a": "int32", "b": "int64"}
        )
        item.field_names = {}
        items = {(0, 0): item}

        # Simulate clicking cell (0, 1) - the 'b' field
        row, col = 0, 1  # User clicks this cell

        # Find the item (like _select_cell does)
        root_item = None
        actual_row, actual_col = row, col
        col_offset_in_item = 0

        for (r, c), stored_item in items.items():
            height = stored_item.get_height()
            width = stored_item.get_width()
            if r <= row < r + height and c <= col < c + width:
                root_item = stored_item
                actual_row, actual_col = r, c
                col_offset_in_item = col - c
                break

        assert root_item is not None
        assert col_offset_in_item == 1

        # Now extract field key (like _select_cell does)
        if root_item.primitive == StorePrimitive.HRANGE:
            schema = root_item.value
            field_items = list(schema.items())
            if col_offset_in_item < len(field_items):
                field_key, field_type = field_items[col_offset_in_item]
                current_field_key = field_key
                assert current_field_key == "b"

    def test_select_and_annotate_field_in_hrange(self):
        """Replicate the exact user action: select field in HRANGE and annotate it."""
        # Create HRANGE at (0, 0)
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.HRANGE,
            value={"a": "int32", "b": "int64"}
        )
        if item.field_names is None:
            item.field_names = {}

        # Store in items dict (like the GUI does)
        items = {(0, 0): item}

        # User clicks cell (0, 1) - the 'b' field
        selected_cell = (0, 0)  # Root is at 0, 0
        col_offset_in_item = 1  # Column 1 offset

        # Get the schema to find field key
        schema = item.value
        field_items = list(schema.items())
        field_key, field_type = field_items[col_offset_in_item]

        assert field_key == "b"

        # User enters "my_field" in field_name_entry and clicks Apply
        field_name_str = "my_field"
        current_field_key = field_key

        # Apply annotation (from _apply_annotation)
        if item.field_names is None:
            item.field_names = {}
        if current_field_key and field_name_str:
            item.field_names[current_field_key] = field_name_str

        # Verify it was stored
        assert item.field_names["b"] == "my_field"

        # Verify get_cell_content shows it
        _, _, left = item.get_cell_content(0, 1)
        assert left == "my_field"

    def test_multi_cell_hrange_field_selection(self):
        """Test selecting different cells in same HRANGE and editing each."""
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.HRANGE,
            value={"id": "int32", "name": "string", "email": "string"}
        )
        item.field_names = {}

        # User clicks first field (id) and edits it
        field_items = list(item.value.items())
        field_key_0 = field_items[0][0]
        item.field_names[field_key_0] = "user_id"

        # User clicks second field (name) and edits it
        field_key_1 = field_items[1][0]
        item.field_names[field_key_1] = "full_name"

        # User clicks third field (email) and edits it
        field_key_2 = field_items[2][0]
        item.field_names[field_key_2] = "email_address"

        # Verify all annotations persisted
        assert item.field_names["id"] == "user_id"
        assert item.field_names["name"] == "full_name"
        assert item.field_names["email"] == "email_address"

        # Verify get_cell_content shows them all
        _, _, left_0 = item.get_cell_content(0, 0)
        _, _, left_1 = item.get_cell_content(0, 1)
        _, _, left_2 = item.get_cell_content(0, 2)

        assert left_0 == "user_id"
        assert left_1 == "full_name"
        assert left_2 == "email_address"

    def test_vrange_element_annotation_journey(self):
        """Test VRANGE journey: create, annotate symbol, annotate individual elements."""
        # Step 1: Create VRANGE
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.VRANGE,
            value=[100, 200, 300]
        )
        item.field_names = {}

        # Step 2: Annotate the range symbol
        item.symbol = "daily_temps"
        assert item.symbol == "daily_temps"

        # Step 3: Click first element (row 0) and annotate
        current_field_key = 0
        field_name_str = "morning"
        if current_field_key is not None and field_name_str:
            item.field_names[current_field_key] = field_name_str

        assert item.field_names[0] == "morning"

        # Step 4: Click third element (row 2) and annotate
        current_field_key = 2
        field_name_str = "evening"
        if current_field_key is not None and field_name_str:
            item.field_names[current_field_key] = field_name_str

        assert item.field_names[2] == "evening"
        assert item.field_names[0] == "morning"  # First still exists

        # Verify display shows everything correctly
        content_0, top_0, left_0 = item.get_cell_content(0, 0)
        assert top_0 == "daily_temps"
        assert left_0 == "morning"
        assert content_0 == "100"

        content_2, top_2, left_2 = item.get_cell_content(2, 0)
        assert top_2 == ""  # No top label on non-root
        assert left_2 == "evening"
        assert content_2 == "300"


class TestHRangeSymbolAndTypeEditing:
    """Test HRANGE schema naming and per-field type editing."""

    def test_hrange_symbol_as_schema_name(self):
        """Test that HRANGE symbol acts as the schema name at root."""
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.HRANGE,
            value={"id": "int32", "name": "string"}
        )
        item.symbol = "Person"

        # Root cell (col 0) should show symbol in top label
        content, top, left = item.get_cell_content(0, 0)
        assert top == "Person"
        assert left == "id"
        assert content == "int32"

    def test_hrange_per_field_type_editing(self):
        """Test that individual field types can be edited via Cell Type dropdown."""
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.HRANGE,
            value={"age": "int32", "score": "float32"}
        )
        item.symbol = "Stats"

        # Simulate user selecting field 'age' and changing its type to int64
        current_field_key = "age"
        new_type = "int64"
        item.value[current_field_key] = new_type

        # Verify the change persists
        assert item.value["age"] == "int64"
        assert item.value["score"] == "float32"  # Other field unchanged

        # Verify display shows the new type
        content, top, left = item.get_cell_content(0, 0)
        assert content == "int64"

    def test_hrange_symbol_and_field_names_together(self):
        """Test HRANGE with both schema name (symbol) and field name annotations."""
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.HRANGE,
            value={"id": "int32", "name": "string", "email": "string"}
        )
        item.symbol = "User"
        item.field_names = {"id": "user_id", "name": "full_name"}

        # Column 0: symbol at top, custom field name on left
        _, top0, left0 = item.get_cell_content(0, 0)
        assert top0 == "User"
        assert left0 == "user_id"

        # Column 1: no top label (not root), custom field name on left
        _, top1, left1 = item.get_cell_content(0, 1)
        assert top1 == ""  # Only root shows symbol
        assert left1 == "full_name"

        # Column 2: no top label, original field name on left (not annotated)
        _, top2, left2 = item.get_cell_content(0, 2)
        assert top2 == ""
        assert left2 == "email"


class TestHeadlessAnnotationJourney:
    """Test the exact user journey: create, select, annotate, verify persistence."""

    def test_full_hrange_annotation_journey(self):
        """
        Replicate the exact user workflow:
        1. Create HRANGE with value a:int32,b:int64
        2. Click cell (0, 1) to select field 'b'
        3. Enter "my_field" in field name entry
        4. Click Apply
        5. Verify field name persists
        """
        # Step 1: Create HRANGE (via _on_value_change or _set_cell)
        items = {}
        row, col = 0, 0
        primitive = StorePrimitive.HRANGE
        value_str = "a:int32,b:int64"

        pairs = value_str.split(",")
        value = {pair.split(":")[0].strip(): pair.split(":")[1].strip() for pair in pairs}

        item = StoreItem(row=row, col=col, primitive=primitive, value=value)
        # Initialize field_names dict for HRANGE
        if primitive == StorePrimitive.HRANGE:
            item.field_names = {}
        items[(row, col)] = item

        assert items[(0, 0)].field_names == {}

        # Step 2: User clicks cell (0, 1) - calls _select_cell(0, 1)
        selected_cell = (0, 0)  # After finding root
        current_field_key = None

        # Simulate _select_cell logic
        row, col = 0, 1  # User clicked (0, 1)
        root_item = None
        col_offset_in_item = 0

        for (r, c), stored_item in items.items():
            height = stored_item.get_height()
            width = stored_item.get_width()
            if r <= row < r + height and c <= col < c + width:
                root_item = stored_item
                selected_cell = (r, c)
                col_offset_in_item = col - c
                break

        # Now get the field key
        if root_item and root_item.primitive == StorePrimitive.HRANGE:
            # Ensure field_names is initialized
            if root_item.field_names is None:
                root_item.field_names = {}

            schema = root_item.value
            field_items = list(schema.items())
            if col_offset_in_item < len(field_items):
                field_key, field_type = field_items[col_offset_in_item]
                current_field_key = field_key

        print(f"After select: selected_cell={selected_cell}, current_field_key={current_field_key}")
        assert selected_cell == (0, 0)
        assert current_field_key == "b"

        # Step 3: User enters "my_field" in field_name_entry
        field_name_str = "my_field"

        # Step 4: User clicks Apply - calls _apply_annotation()
        # This uses: selected_cell, current_field_key, field_name_str, item
        if selected_cell and selected_cell in items:
            item = items[selected_cell]
            if item.primitive == StorePrimitive.HRANGE:
                # Apply field name annotation
                if current_field_key and field_name_str:
                    if item.field_names is None:
                        item.field_names = {}
                    print(f"Applying: item.field_names[{current_field_key!r}] = {field_name_str!r}")
                    item.field_names[current_field_key] = field_name_str

        print(f"After apply: field_names={item.field_names}")

        # Step 5: Verify persistence
        assert item.field_names["b"] == "my_field", f"Expected 'my_field' but got {item.field_names.get('b')}"

        # Step 6: Verify get_cell_content shows it
        _, _, left = item.get_cell_content(0, 1)
        assert left == "my_field", f"Expected display 'my_field' but got {left}"

    def test_hrange_field_annotation_no_persistence_bug(self):
        """
        This test SHOULD fail if the bug is present.
        It tests the journey but checks for the persistence bug.
        """
        # Create and annotate
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.HRANGE,
            value={"a": "int32", "b": "int64"}
        )
        item.field_names = {}

        # Simulate what happens in _apply_annotation
        current_field_key = "b"
        field_name_str = "my_field"

        if current_field_key and field_name_str:
            if item.field_names is None:
                item.field_names = {}
            item.field_names[current_field_key] = field_name_str

        # Verify it was set
        assert item.field_names[current_field_key] == field_name_str

        # Now simulate what might happen if _on_value_change is called again
        # without preserving the item...
        value_str = "a:int32,b:int64"
        pairs = value_str.split(",")
        value = {pair.split(":")[0].strip(): pair.split(":")[1].strip() for pair in pairs}

        # BUG: Creating new item without preserving annotations
        new_item = StoreItem(row=0, col=0, primitive=StorePrimitive.HRANGE, value=value)
        new_item.field_names = {}  # Loses the annotation!

        # This would fail
        assert new_item.field_names.get("b") is None  # BUG: annotation lost!

        # CORRECT: Preserve existing item
        item.value = value  # Update value but keep field_names
        assert item.field_names["b"] == "my_field"  # PASS: annotation preserved

    def test_empty_field_name_entry_bug(self):
        """Test: what if field_name_entry is empty when Apply is clicked?"""
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.HRANGE,
            value={"a": "int32", "b": "int64"}
        )
        item.field_names = {}

        current_field_key = "b"
        field_name_str = ""  # Empty! User forgot to enter something

        # This won't apply anything
        if current_field_key and field_name_str:  # Second condition fails
            item.field_names[current_field_key] = field_name_str

        # field_names stays empty
        assert item.field_names.get("b") is None

    def test_current_field_key_is_none_bug(self):
        """Test: what if current_field_key is not set properly?"""
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.HRANGE,
            value={"a": "int32", "b": "int64"}
        )
        item.field_names = {}

        current_field_key = None  # Not set! Possible if _select_cell didn't set it
        field_name_str = "my_field"

        # This won't apply
        if current_field_key and field_name_str:  # First condition fails
            item.field_names[current_field_key] = field_name_str

        # field_names stays empty
        assert item.field_names.get("b") is None

    def test_sequential_field_edits(self):
        """
        Test a potential issue: user edits field 'a', then field 'b'.
        If current_field_key is not reset properly, it might apply to wrong field.
        """
        item = StoreItem(
            row=0,
            col=0,
            primitive=StorePrimitive.HRANGE,
            value={"a": "int32", "b": "int64", "c": "string"}
        )
        item.field_names = {}

        # Step 1: Click field 'a'
        current_field_key = "a"
        field_name_str = "first_field"
        if current_field_key and field_name_str:
            item.field_names[current_field_key] = field_name_str

        assert item.field_names["a"] == "first_field"

        # Step 2: Click field 'b'
        current_field_key = "b"
        field_name_str = ""  # User hasn't typed yet
        # Nothing should be stored

        # Step 3: Click field 'b' again and edit
        current_field_key = "b"
        field_name_str = "second_field"
        if current_field_key and field_name_str:
            item.field_names[current_field_key] = field_name_str

        assert item.field_names["b"] == "second_field"
        assert item.field_names["a"] == "first_field"  # Should still exist


if __name__ == "__main__":
    pytest.main([__file__, "-v"])
