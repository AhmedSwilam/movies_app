import 'package:flutter/material.dart';

class ScrollableFillRemainingWidget extends StatelessWidget {
  final bool hasScrollBody;
  final bool fillOverscroll;
  final Widget child;

  const ScrollableFillRemainingWidget({
    super.key,
    this.hasScrollBody = false,
    this.fillOverscroll = false,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverFillRemaining(
          hasScrollBody: hasScrollBody,
          fillOverscroll: fillOverscroll,
          child: child,
        ),
      ],
    );
  }
}
