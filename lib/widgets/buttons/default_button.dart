import 'package:tourist/common/theme_model.dart';
import 'package:tourist/widgets/bounce.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DefaultButton extends StatelessWidget {
  final Widget child;
  final void Function()? onPressed;
  final double height;
  final double? width;
  final Color? color;
  final EdgeInsets margin;

  const DefaultButton({
    Key? key,
    required this.child,
    required this.onPressed,
    this.height = 55,
    this.width,
    this.color,
    this.margin = EdgeInsets.zero,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeModel = Provider.of<ThemeModel>(context);
    return Container(
      margin: margin,
      height: height,
      width: width,
      child: Bounce(
        onPressed: onPressed ?? () {},
        child: TextButton(
          onPressed: null,
          style: themeModel.theme.textButtonTheme.style?.copyWith(
            backgroundColor: color != null
                ? WidgetStateProperty.all(color)
                : null,
          ),
          child: child,
        ),
      ),
    );
  }
}
