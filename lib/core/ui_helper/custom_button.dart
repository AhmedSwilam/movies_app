import 'package:flutter/material.dart';

import '../../constants/constants.dart';
import '../../constants/size_config.dart';
import 'custom_image_view.dart';

class CustomDarkButton extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final VoidCallback onPressed;

  const CustomDarkButton({super.key, required this.text, required this.onPressed, this.backgroundColor = Colors.black});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: SizeConfig.infinityWidth,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: backgroundColor,
          padding: const EdgeInsets.only(left: 10, right: 10),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
        onPressed: onPressed,
        child: Text(text, style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}

class CustomLightButton extends StatelessWidget {
  final String text;

  final VoidCallback onPressed;

  const CustomLightButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: Colors.white, // Text color
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
      onPressed: onPressed,
      child: Text(text, style: const TextStyle(fontSize: 16, color: Colors.black87)),
    );
  }
}

class CustomTransparentButton extends StatelessWidget {
  final String text;
  final double hPadding;
  final double vPadding;
  final Color foregroundColor;
  final Color backgroundColor;
  final Color textColor;
  final bool showBorder;
  final VoidCallback onPressed;
  final Widget? leading;

  const CustomTransparentButton({
    super.key,
    required this.text,
    this.hPadding = 30,
    this.vPadding = 14,
    this.foregroundColor = AppColors.primary,
    this.backgroundColor = Colors.transparent,
    this.textColor = Colors.white,
    this.showBorder = true,
    required this.onPressed,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        foregroundColor: foregroundColor,
        backgroundColor: backgroundColor, // Text color
        padding: EdgeInsets.symmetric(vertical: vPadding, horizontal: hPadding),
        shape: RoundedRectangleBorder(
          side: BorderSide(color: showBorder ? foregroundColor : Colors.transparent),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      onPressed: onPressed,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (leading != null) ...[
            leading!,
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Text(
              text,
              style: TextStyle(fontSize: 16, color: textColor),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class CustomImageButton extends StatelessWidget {
  final String image;
  final Color backgroundColor;
  final VoidCallback onPressed;

  const CustomImageButton({
    super.key,
    required this.image,
    this.backgroundColor = Colors.white,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor, // Text color
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
      onPressed: onPressed,
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: GestureDetector(
          onTap: onPressed,
          child: CustomImageView(imagePath: image),
        ),
      ),
    );
  }
}
