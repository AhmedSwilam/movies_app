import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../constants/constants.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController? controller;
  final bool obscureText;
  final int? maxLength;
  final TextInputType? keyboardType;
  final String? titleText;
  final String? hintText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? suffixText;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final bool readOnly;
  final bool enabled;
  final bool? enableInteractiveSelection;
  final GestureTapCallback? onTap;

  const CustomTextFormField({
    this.controller,
    this.obscureText = false,
    this.maxLength,
    this.keyboardType,
    this.titleText,
    this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.suffixText,
    this.inputFormatters,
    this.validator,
    this.onChanged,
    super.key,
    this.readOnly = false,
    this.enabled = true,
    this.enableInteractiveSelection,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textField = _buildTextField(context);

    if (titleText != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(titleText!, style: AppTextStyles.licorice),
          const SizedBox(height: 8.0),
          textField,
        ],
      );
    }

    return textField;
  }

  Widget _buildTextField(BuildContext context) {
    return TextFormField(
      key: key,
      controller: controller,
      obscureText: obscureText,
      maxLengthEnforcement: MaxLengthEnforcement.enforced,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      keyboardType: keyboardType,
      onChanged: onChanged,
      validator: validator,
      readOnly: readOnly,
      enabled: enabled,
      enableInteractiveSelection: enableInteractiveSelection,
      onTap: onTap,
      inputFormatters: _buildInputFormatters(),
      style: AppTextStyles.licorice,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.all(16.0),
        isDense: true,
        fillColor: enabled ? Colors.white : AppColors.platinum,
        hintText: titleText ?? hintText,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        suffixText: suffixText,
      ),
    );
  }

  List<TextInputFormatter> _buildInputFormatters() {
    final formatters = <TextInputFormatter>[];

    if (inputFormatters != null) {
      formatters.addAll(inputFormatters!);
    }

    if (maxLength != null) {
      formatters.add(LengthLimitingTextInputFormatter(maxLength));
    }

    return formatters;
  }
}
