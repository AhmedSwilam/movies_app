
import 'package:flutter/material.dart';

import '../../constants/constants.dart';


class CustomDropdown<T> extends StatelessWidget {
  final String? labelText;
  final T? value;
  final ValueChanged<T?>? onChanged;
  final List<DropdownMenuItem<T>> items;
  final Color backgroundColor;
  final bool showBorder;
  final Color borderColor;

  const CustomDropdown({
    super.key,
    this.labelText,
    this.value,
    this.onChanged,
    required this.items,
    this.backgroundColor = Colors.transparent,
    this.showBorder = false,
    this.borderColor = AppColors.primary, // Default border color
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
        border: showBorder
            ? Border.all(color: borderColor, width: 0.5)
            : null, // Optional border
      ),
      child: DropdownButtonFormField<T>(
        value: value,
        onChanged: onChanged,
        isExpanded: true,
        items: items,
        dropdownColor: AppColors.refuseBG,
        style: const TextStyle(color: Colors.black),
        icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white),
        decoration: InputDecoration(
          labelText: labelText, // Floating label
          labelStyle: const TextStyle(color: AppColors.primary),
          isDense: true, // Makes layout tighter
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide:
                BorderSide(color: borderColor), // Consistent border color
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
                color: borderColor), // Consistent border color when enabled
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
                color: borderColor), // Consistent border color when focused
          ),
          filled: true,
          fillColor: Colors.transparent,
          contentPadding: const EdgeInsets.symmetric(
              vertical: 10, horizontal: 12), // Adjust this value
        ),
      ),
    );
  }
}
