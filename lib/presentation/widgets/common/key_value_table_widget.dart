import 'package:flutter/material.dart';

class KeyValueRow {
  final String key;
  final String value;
  final bool isEnabled;
  final String? description;

  const KeyValueRow({
    required this.key,
    required this.value,
    this.isEnabled = true,
    this.description,
  });
}

class KeyValueTableWidget extends StatefulWidget {
  final List<KeyValueRow> rows;
  final ValueChanged<int>? onRowDeleted;
  final void Function(int index, KeyValueRow row)? onRowUpdated;
  final VoidCallback? onRowAdded;
  final String keyPlaceholder;
  final String valuePlaceholder;

  const KeyValueTableWidget({
    super.key,
    required this.rows,
    this.onRowDeleted,
    this.onRowUpdated,
    this.onRowAdded,
    this.keyPlaceholder = "Key",
    this.valuePlaceholder = "Value",
  });

  @override
  State<KeyValueTableWidget> createState() => _KeyValueTableWidgetState();
}

class _KeyValueTableWidgetState extends State<KeyValueTableWidget> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
          // Table Header
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          color: Theme.of(context).brightness == Brightness.light 
              ? Colors.grey.shade100 
              : Theme.of(context).colorScheme.surfaceContainerHighest.withOpacity(0.5),
          child: Row(
            children: [
              const SizedBox(width: 32), // Checkbox space
              Expanded(
                flex: 1,
                child: Text(
                  widget.keyPlaceholder,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                flex: 1,
                child: Text(
                  widget.valuePlaceholder,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
               const SizedBox(width: 16),
              const Expanded(
                flex: 1,
                child: Text(
                  "Description",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 48), // Delete icon space
            ],
          ),
        ),
        const Divider(height: 1),
        // List
        Expanded(
          child: ListView.separated(
            controller: _scrollController,
            itemCount: widget.rows.length + 1, // +1 for the empty "Add new" row
            separatorBuilder: (c, i) => const Divider(height: 1),
            itemBuilder: (context, index) {
              if (index == widget.rows.length) {
                // Empty row to trigger add
                return _buildInputRow(
                  context, 
                  index, 
                  isLast: true,
                );
              }
              return _buildInputRow(
                context, 
                index, 
                row: widget.rows[index],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildInputRow(BuildContext context, int index, {KeyValueRow? row, bool isLast = false}) {
    // Controllers could be created here or managed. 
    // For simplicity efficiently, we can use simple TextFields with onChange that don't lose focus.
    // However, rebuilding on every char might differ focus. 
    // Ideally we use TextEditingControllers, but we need to manage their lifecycle matching the list.
    // For this generic widget, stateless inputs that rely on parent state might be tricky for focus.
    // We will use Keyed Subtrees or unique keys if we had them.
    // Let's try simple stateless inputs first.
    
    final isEnabled = row?.isEnabled ?? false;

    return Opacity(
      opacity: (isEnabled || isLast) ? 1.0 : 0.5,
      child: Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Row(
          children: [
            // Checkbox
            SizedBox(
              width: 32,
              child: isLast ? null : Checkbox(
                value: isEnabled,
                onChanged: (val) {
                  if (widget.onRowUpdated != null && row != null) {
                    widget.onRowUpdated!(index, KeyValueRow(
                      key: row.key,
                      value: row.value,
                      description: row.description,
                      isEnabled: val ?? true
                    ));
                  }
                },
              ),
            ),
            // Key
            Expanded(
              flex: 1,
              child: TextFormField(
                initialValue: isLast ? '' : row?.key,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                  isDense: true,
                ),
                onChanged: (val) {
                  if (isLast) {
                    // Start adding a new row
                    if (val.isNotEmpty && widget.onRowAdded != null) {
                      widget.onRowAdded!();
                      // We need to wait for state update to focus correctly, 
                      // but basic implementation: just add blank row and let user type there?
                      // Actually commonly, typing in the last empty row adds it and creates a new empty one.
                      // For now, let's keep it simple: Adding is manual or auto?
                      // Auto-add logic: Trigger onRowAdded, which adds a blank row to the list. 
                      // Then this row becomes index N, and a new N+1 is created.
                    }
                  } else {
                    if (widget.onRowUpdated != null && row != null) {
                       widget.onRowUpdated!(index, KeyValueRow(
                        key: val,
                        value: row.value,
                        description: row.description,
                        isEnabled: row.isEnabled
                      ));
                    }
                  }
                },
              ),
            ),
             const VerticalDivider(width: 1),
            // Value
            Expanded(
              flex: 1,
              child: TextFormField(
                initialValue: isLast ? '' : row?.value,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                  isDense: true,
                  hintText: isLast ? "Value" : null,
                ),
                onChanged: (val) {
                   if (isLast) {
                     if (val.isNotEmpty && widget.onRowAdded != null) {
                        widget.onRowAdded!();
                     }
                   } else {
                      if (widget.onRowUpdated != null && row != null) {
                       widget.onRowUpdated!(index, KeyValueRow(
                        key: row.key,
                        value: val,
                        description: row.description,
                        isEnabled: row.isEnabled
                      ));
                    }
                   }
                },
              ),
            ),
            const VerticalDivider(width: 1),
            // Description
             Expanded(
              flex: 1,
              child: TextFormField(
                initialValue: isLast ? '' : row?.description,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                  isDense: true,
                  hintText: isLast ? "Description" : null,
                ),
                onChanged: (val) {
                    if (!isLast && widget.onRowUpdated != null && row != null) {
                       widget.onRowUpdated!(index, KeyValueRow(
                        key: row.key,
                        value: row.value,
                        description: val,
                        isEnabled: row.isEnabled
                      ));
                    }
                },
              ),
            ),
            // Delete Action
            SizedBox(
              width: 40,
              child: isLast ? null : IconButton(
                icon: const Icon(Icons.delete_outline, size: 18),
                onPressed: () {
                  if (widget.onRowDeleted != null) {
                    widget.onRowDeleted!(index);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
