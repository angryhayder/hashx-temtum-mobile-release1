

import 'package:flutter/material.dart';
import 'package:tourist/utils/constants.dart';

class SearchBarStyleContainer extends StatelessWidget {
  final Widget? child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  const SearchBarStyleContainer({
    super.key,
    this.child,
    this.padding,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final content = Container(
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Constants.colorSecondaryBackground,
        borderRadius: BorderRadius.circular(40),
      ),
      child: DefaultTextStyle(
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: Constants.colorBlack.withValues(alpha: 0.6),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.search_rounded,
              color: Constants.colorBlack,
            ),
            const SizedBox(width: 8),
            if (child != null) child!,
          ],
        ),
      ),
    );

    return onTap != null
        ? InkWell(
      borderRadius: BorderRadius.circular(40),
      onTap: onTap,
      child: content,
    )
        : content;
  }
}
