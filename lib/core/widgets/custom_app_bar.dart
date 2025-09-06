import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../constants/constants.dart';
import '../services/app_navigator.dart';

class CustomAppBar {
  CustomAppBar._();

  static PreferredSize appBar(
      BuildContext context, {
        bool centerTitle = true,
        String? title,
        Widget? titleWidget,
        Widget? leading,
        bool? showLeading,
        List<Widget>? actions,
        PreferredSizeWidget? bottom,
      }) {
    final bool hasPreviousRoute = ModalRoute.of(context)?.canPop ?? false;
    final bool displayLeading = showLeading ?? hasPreviousRoute;

    return PreferredSize(
      preferredSize: Size.fromHeight(
        (bottom?.preferredSize.height ?? 0) + kToolbarHeight,
      ),
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.25),
              offset: const Offset(0.0, 4.0),
              blurRadius: 4.0,
            ),
          ],
        ),
        child: AppBar(
          automaticallyImplyLeading: false,
          centerTitle: centerTitle,
          title: titleWidget ??
              (title != null
                  ? Text(title, style: AppTextStyles.w500White)
                  : null),
          leading: displayLeading
              ? (leading ?? _buildCustomBackButton(context))
              : const SizedBox(),
          leadingWidth: displayLeading ? 80.0 : 0.0,
          actions: actions,
          bottom: bottom,
        ),
      ),
    );
  }

  static Widget _buildCustomBackButton(BuildContext context) {
    return IconButton(
      icon: Icon(
        context.locale.languageCode == "en"
            ? Iconsax.arrow_left_2_outline
            : Iconsax.arrow_right_3_outline,
        color: Colors.white,
      ),
      onPressed: () {
        if (AppNavigator.canPop(context)) {
          AppNavigator.maybePop(context);
        }
      },
    );
  }
}
