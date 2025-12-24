import 'package:tourist/common/theme_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DefaultOutlinedButton extends StatelessWidget {
  final bool withUnderline;
  final Widget child;
  final void Function()? onPressed;
  final double height;
  final Color? color;
  final double borderRadius;

  const DefaultOutlinedButton({
    Key? key,
    required this.child,
    required this.onPressed,
    this.borderRadius = 5,
    this.height = 55,
    this.withUnderline = true,
    this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeModel = Provider.of<ThemeModel>(context);

    return SizedBox(
      height: height,
      child: TextButton(
        style: themeModel.theme.textButtonTheme.style!.copyWith(
          foregroundColor: WidgetStateProperty.all<Color>(
            color ?? themeModel.secondTextColor,
          ),
          backgroundColor: WidgetStateProperty.all(Colors.white),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              side: BorderSide(
                color: color ?? themeModel.secondTextColor,
                width: 2,
              ),
            ),
          ),
          textStyle: WidgetStateProperty.all(
            themeModel.theme.textTheme.displaySmall!.apply(
              decoration: withUnderline
                  ? TextDecoration.underline
                  : TextDecoration.none,
            ),
          ),
          elevation: WidgetStateProperty.all(0),
        ),
        onPressed: onPressed,
        child: child,
      ),
    );
  }
}
