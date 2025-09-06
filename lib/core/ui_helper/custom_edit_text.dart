import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../constants/constants.dart';


class CustomTextField extends StatefulWidget {
  final String hintText;
  final TextEditingController controller;
  final bool obscureText;
  final Color backgroundColor;
  final bool enabled;
  final bool readOnly;
  final int? minLines;
  final int? maxLines;
  final Icon? suffixIcon;
  final Icon? prefixIcon;
  final TextInputType keyboardType;
  final bool onlyChars;
  final bool requireSpecialChars;
  final bool requireOnlyEnglishCharacter;
  final bool requireOnlyEnglishCharAndSpecialChar;
  final bool showError;
  final bool autoExpand;
  final Color? disabledTextColor;
  final Function()? onTap;
  final String? Function(String?)? validator;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;

  const CustomTextField({
    super.key,
    required this.hintText,
    required this.controller,
    this.onTap,
    this.obscureText = false,
    this.backgroundColor = AppColors.white,
    this.enabled = true,
    this.readOnly = false,
    this.minLines = 1,
    this.maxLines = 1,
    this.suffixIcon,
    this.prefixIcon,
    this.keyboardType = TextInputType.text,
    this.onlyChars = false,
    this.requireSpecialChars = false,
    this.requireOnlyEnglishCharacter = false,
    this.requireOnlyEnglishCharAndSpecialChar = false,
    this.showError = false,
    this.autoExpand = false,
    this.disabledTextColor,
    this.validator,
    this.focusNode,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
  });

  @override
  CustomTextFieldState createState() => CustomTextFieldState();
}

class CustomTextFieldState extends State<CustomTextField> {
  bool _isObscured = true;
  bool _passwordValidationError = false;
  late TextEditingController _controller;
  double _textFieldHeight = 44.0;

  @override
  void initState() {
    super.initState();
    _isObscured = widget.obscureText;
    _controller = widget.controller;
    if (widget.autoExpand) {
      _controller.addListener(_calculateLines);
    }
  }

  @override
  void dispose() {
    if (widget.autoExpand) {
      _controller.removeListener(_calculateLines);
    }
    super.dispose();
  }

  void _toggleVisibility() {
    setState(() {
      _isObscured = !_isObscured;
    });
  }

  void _calculateLines() {
    if (!widget.autoExpand || !mounted) return;

    final text = _controller.text;
    if (text.isEmpty) {
      if (_textFieldHeight != 44.0) {
        setState(() => _textFieldHeight = 44.0);
      }
      return;
    }

    final textSpan = TextSpan(
      text: text,
      style: const TextStyle(fontSize: 16.0),
    );

    final textPainter = TextPainter(
      text: textSpan,
      maxLines: widget.maxLines,
      textDirection: TextDirection.ltr,
    );

    textPainter.layout(maxWidth: MediaQuery.of(context).size.width - 80);

    final lineCount = textPainter.computeLineMetrics().length;
    final newHeight = 24.0 * lineCount.clamp(
      widget.minLines ?? 1,
      widget.maxLines ?? 999,
    ).toDouble() + 20.0; // Add padding

    if ((newHeight - _textFieldHeight).abs() > 5.0) {
      setState(() => _textFieldHeight = newHeight);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          constraints: BoxConstraints(
            minHeight: 44.0,
            maxHeight: widget.autoExpand
                ? _textFieldHeight
                : (widget.maxLines != null ? 44.0 * widget.maxLines! : double.infinity),
          ),
          child: TextField(
            controller: _controller,
            focusNode: widget.focusNode,
            textInputAction: widget.textInputAction,
            onTap: widget.onTap,
            onChanged: widget.onChanged,
            onSubmitted: widget.onSubmitted,
            obscureText: _isObscured,
            enabled: widget.enabled,
            readOnly: widget.readOnly,
            maxLines: widget.autoExpand ? null : widget.maxLines,
            minLines: widget.autoExpand ? widget.minLines : null,
            keyboardType: widget.keyboardType,
            inputFormatters: _getInputFormatters(),
            style: TextStyle(
              color: widget.enabled ? Colors.black54 : Colors.grey,
            ),
            decoration: InputDecoration(
              hintText: widget.hintText,
              hintStyle: const TextStyle(color: Colors.grey),
              alignLabelWithHint: true,
              filled: true,
              fillColor: widget.backgroundColor,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AppColors.primaryLight, width: 0.8),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AppColors.primaryLight, width: 0.8),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AppColors.primaryLight, width: 1.2),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Colors.red, width: 0.8),
              ),
              prefixIcon: widget.prefixIcon,
              suffixIcon: widget.obscureText
                  ? IconButton(
                icon: Icon(
                  _isObscured ? Icons.visibility : Icons.visibility_off,
                  color: AppColors.primaryLight,
                ),
                onPressed: _toggleVisibility,
              )
                  : widget.suffixIcon,
            ),
          ),
        ),
        if (widget.showError && _passwordValidationError)
          Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: Text(
              widget.validator?.call(_controller.text) ??
                  'Password must contain at least one special character and be at least 6 characters long.',
              style: const TextStyle(
                color: Colors.red,
                fontSize: 12,
              ),
            ),
          ),
      ],
    );
  }

  List<TextInputFormatter>? _getInputFormatters() {
    if (widget.onlyChars) {
      return [FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]'))];
    } else if (widget.requireSpecialChars) {
      return [
        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9!@#\$&*~\\]')),
      ];
    } else if (widget.requireOnlyEnglishCharacter) {
      return [
        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z]')),
      ];
    } else if (widget.requireOnlyEnglishCharAndSpecialChar) {
      return [
        FilteringTextInputFormatter.allow(
          RegExp(r'[a-zA-Z0-9!@#$%^&*(),.?":{}|<>\\ ]'),
        ),
      ];
    }
    return null;
  }
}
