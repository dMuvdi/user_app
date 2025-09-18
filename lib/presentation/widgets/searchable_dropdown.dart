import 'package:flutter/material.dart';

class SearchableDropdown<T> extends StatefulWidget {
  const SearchableDropdown({
    super.key,
    required this.label,
    required this.items,
    required this.value,
    required this.onChanged,
    this.validator,
    this.itemBuilder,
    this.enabled = true,
    this.hintText,
    this.searchHint = 'Search...',
    this.maxHeight = 300,
  });

  final String label;
  final List<T> items;
  final T? value;
  final void Function(T?)? onChanged;
  final String? Function(T?)? validator;
  final String Function(T)? itemBuilder;
  final bool enabled;
  final String? hintText;
  final String searchHint;
  final double maxHeight;

  @override
  State<SearchableDropdown<T>> createState() => _SearchableDropdownState<T>();
}

class _SearchableDropdownState<T> extends State<SearchableDropdown<T>> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  bool _isOpen = false;
  List<T> _filteredItems = [];

  @override
  void initState() {
    super.initState();
    _filteredItems = widget.items;
    _updateSearchController();
  }

  @override
  void didUpdateWidget(SearchableDropdown<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.items != widget.items) {
      _filteredItems = widget.items;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _filterItems();
        }
      });
    }
    if (oldWidget.value != widget.value) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _updateSearchController();
        }
      });
    }
  }

  void _updateSearchController() {
    if (widget.value != null && widget.itemBuilder != null) {
      _searchController.text = widget.itemBuilder!(widget.value as T);
    } else if (widget.value != null) {
      _searchController.text = widget.value.toString();
    } else {
      _searchController.text = '';
    }
    // Don't call setState here as this is just updating the controller text
  }

  void _filterItems() {
    final searchText = _searchController.text.toLowerCase();
    setState(() {
      _filteredItems =
          widget.items.where((item) {
            final itemText =
                (widget.itemBuilder?.call(item) ?? item.toString())
                    .toLowerCase();
            return itemText.contains(searchText);
          }).toList();
    });
  }

  void _toggleDropdown() {
    if (!widget.enabled) return;

    setState(() {
      _isOpen = !_isOpen;
      if (_isOpen) {
        _searchFocusNode.requestFocus();
        _searchController.selection = TextSelection.fromPosition(
          TextPosition(offset: _searchController.text.length),
        );
      } else {
        _searchFocusNode.unfocus();
        _updateSearchController();
      }
    });
  }

  void _selectItem(T item) {
    widget.onChanged?.call(item);
    _updateSearchController();
    setState(() {
      _isOpen = false;
    });
    _searchFocusNode.unfocus();
  }

  void _clearSelection() {
    widget.onChanged?.call(null);
    _searchController.clear();
    setState(() {
      _isOpen = false;
    });
    _searchFocusNode.unfocus();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(context),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: _toggleDropdown,
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(
                color:
                    _isOpen
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context).colorScheme.outline,
                width: _isOpen ? 2 : 1,
              ),
              borderRadius: BorderRadius.circular(12),
              color:
                  widget.enabled
                      ? Theme.of(context).colorScheme.surface
                      : Theme.of(context).colorScheme.surfaceContainerHighest,
            ),
            child: Column(
              children: [
                // Input field
                TextFormField(
                  controller: _searchController,
                  focusNode: _searchFocusNode,
                  enabled: widget.enabled && _isOpen,
                  onChanged:
                      widget.enabled && _isOpen ? (_) => _filterItems() : null,
                  decoration: InputDecoration(
                    hintText: widget.hintText,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    suffixIcon: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (widget.value != null && widget.enabled)
                          IconButton(
                            icon: Icon(
                              Icons.clear,
                              color:
                                  Theme.of(
                                    context,
                                  ).colorScheme.onSurfaceVariant,
                            ),
                            onPressed: _clearSelection,
                          ),
                        IconButton(
                          icon: Icon(
                            _isOpen
                                ? Icons.arrow_drop_up
                                : Icons.arrow_drop_down,
                            color:
                                Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                          onPressed: _toggleDropdown,
                        ),
                      ],
                    ),
                  ),
                  validator:
                      widget.validator != null
                          ? (String? value) => widget.validator!(widget.value)
                          : null,
                ),

                // Dropdown list
                if (_isOpen && _filteredItems.isNotEmpty)
                  Container(
                    constraints: BoxConstraints(maxHeight: widget.maxHeight),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      border: Border(
                        top: BorderSide(
                          color: Theme.of(
                            context,
                          ).colorScheme.outline.withValues(alpha: 0.2),
                        ),
                      ),
                    ),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: _filteredItems.length,
                      itemBuilder: (context, index) {
                        final item = _filteredItems[index];
                        final isSelected = item == widget.value;

                        return InkWell(
                          onTap: () => _selectItem(item),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  isSelected
                                      ? Theme.of(
                                        context,
                                      ).colorScheme.primaryContainer
                                      : null,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    widget.itemBuilder?.call(item) ??
                                        item.toString(),
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyMedium?.copyWith(
                                      color:
                                          isSelected
                                              ? Theme.of(
                                                context,
                                              ).colorScheme.onPrimaryContainer
                                              : Theme.of(
                                                context,
                                              ).colorScheme.onSurface,
                                      fontWeight:
                                          isSelected
                                              ? FontWeight.w600
                                              : FontWeight.normal,
                                    ),
                                  ),
                                ),
                                if (isSelected)
                                  Icon(
                                    Icons.check,
                                    color:
                                        Theme.of(
                                          context,
                                        ).colorScheme.onPrimaryContainer,
                                    size: 20,
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                // No results message
                if (_isOpen &&
                    _filteredItems.isEmpty &&
                    _searchController.text.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      border: Border(
                        top: BorderSide(
                          color: Theme.of(
                            context,
                          ).colorScheme.outline.withValues(alpha: 0.2),
                        ),
                      ),
                    ),
                    child: Text(
                      'No results found',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLabel(BuildContext context) {
    if (widget.label.contains('*')) {
      // Split the label to separate the asterisk
      final parts = widget.label.split('*');
      return RichText(
        text: TextSpan(
          text: parts[0].trim(),
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onSurface,
          ),
          children: [
            TextSpan(
              text: ' *',
              style: TextStyle(
                color: Theme.of(context).colorScheme.error,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      );
    } else {
      return Text(
        widget.label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      );
    }
  }
}
