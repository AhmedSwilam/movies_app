import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';

import '../../constants/constants.dart';

class SearchableDropdown<T> extends StatefulWidget {
  final TextEditingController? searchController;
  final List<T> items;
  final T? selectedItem;
  final ValueChanged<T?> onChanged;
  final String Function(T item) displayStringForOption;
  final String? Function(String?)? validator;
  final String? labelText;
  final String? hintText;
  final String? footerButtonText;
  final VoidCallback? onFooterButtonTap;

  const SearchableDropdown({
    super.key,
    this.searchController,
    required this.items,
    this.selectedItem,
    required this.onChanged,
    required this.displayStringForOption,
    this.labelText,
    this.hintText,
    this.validator,
    this.footerButtonText,
    this.onFooterButtonTap,
  });

  @override
  State<SearchableDropdown<T>> createState() => _SearchableDropdownState<T>();
}

class _SearchableDropdownState<T> extends State<SearchableDropdown<T>> {
  final LayerLink _layerLink = LayerLink();
  late final TextEditingController _searchController;

  late final ValueNotifier<bool> isOpen;
  late final ValueNotifier<List<T>> filteredItems;

  OverlayEntry? _overlayEntry;

  @override
  void initState() {
    super.initState();
    isOpen = ValueNotifier(false);
    filteredItems = ValueNotifier(widget.items);
    _searchController = widget.searchController ?? TextEditingController();

    if (widget.selectedItem != null) {
      _searchController.text = widget.displayStringForOption(
        widget.selectedItem as T,
      );
    }
  }

  @override
  void deactivate() {
    _overlayEntry?.dispose();
    super.deactivate();
  }

  @override
  void dispose() {
    if (widget.searchController == null) {
      _searchController.dispose();
    }
    isOpen.dispose();
    filteredItems.dispose();
    super.dispose();
  }

  void _toggleDropdown() {
    if (isOpen.value) {
      _overlayEntry?.remove();
      isOpen.value = false;
    } else {
      filteredItems.value = widget.items;
      _createOverlayEntry();
      isOpen.value = true;
    }
  }

  void _filterItems(String query) {
    filteredItems.value = widget.items
        .where(
          (item) => widget
              .displayStringForOption(item)
              .toLowerCase()
              .contains(query.toLowerCase()),
        )
        .toList();

    _overlayEntry?.markNeedsBuild();
  }

  void _createOverlayEntry() {
    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;
    final screenHeight = MediaQuery.of(context).size.height;
    final screenOffset = renderBox.localToGlobal(Offset.zero).dy;
    final availableHeight = screenHeight - screenOffset - size.height - 50;
    final maxHeight = availableHeight > 500 ? 500 : availableHeight;

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        width: size.width,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(0, size.height + 5),
          child: Material(
            elevation: 4,
            child: Padding(
              padding: EdgeInsets.only(bottom: 10.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: maxHeight.toDouble(),
                    ),
                    child: ValueListenableBuilder<List<T>>(
                      valueListenable: filteredItems,
                      builder: (context, list, _) => ListView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        itemCount: list.length,
                        itemBuilder: (context, index) {
                          final item = list[index];
                          return ListTile(
                            dense: true,
                            title: Text(widget.displayStringForOption(item)),
                            onTap: () {
                              _searchController.text = widget
                                  .displayStringForOption(item);
                              widget.onChanged(item);
                              _toggleDropdown();
                            },
                          );
                        },
                      ),
                    ),
                  ),
                  if (widget.footerButtonText != null &&
                      widget.onFooterButtonTap != null)
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        border: Border(
                          top: BorderSide(
                            color: AppColors.quickSilver.withValues(alpha: 0.5),
                            width: 1,
                          ),
                        ),
                      ),
                      child: TextButton(
                        onPressed: () {
                          widget.onFooterButtonTap?.call();
                          _toggleDropdown();
                        },
                        child: Text(widget.footerButtonText!),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      autovalidateMode: AutovalidateMode.onUserInteraction,
      initialValue: widget.selectedItem != null
          ? widget.displayStringForOption(widget.selectedItem as T)
          : null,
      validator: widget.validator,
      builder: (FormFieldState<String> formState) {
        return CompositedTransformTarget(
          link: _layerLink,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(4.0),
              border: Border.all(
                color: formState.hasError
                    ? AppColors.fireOpal
                    : AppColors.quickSilver.withValues(alpha: 0.5),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    readOnly: false,
                    decoration: InputDecoration(
                      hintText: widget.hintText,
                      border: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                    ),
                    onTap: _toggleDropdown,
                    onChanged: (value) {
                      if (_searchController.text.isNotEmpty && !isOpen.value) {
                        _createOverlayEntry();
                        isOpen.value = true;
                      }
                      _filterItems(value);
                    },
                  ),
                ),
                ValueListenableBuilder<bool>(
                  valueListenable: isOpen,
                  builder: (_, open, _) => IconButton(
                    icon: Icon(
                      open
                          ? Iconsax.arrow_up_2_outline
                          : Iconsax.arrow_down_1_outline,
                      color: AppColors.philippineGray,
                    ),
                    onPressed: _toggleDropdown,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
