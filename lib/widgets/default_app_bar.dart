import 'package:tourist/common/theme_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DefaultAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final Widget? leading;
  final List<Widget> actions;
  final double height;
  final PreferredSizeWidget? bottom;
  final bool centreTitle;
  const DefaultAppBar(
      {Key? key,
      this.title,
      this.leading,
      this.actions = const [],
      this.height = 56,
      this.bottom,
      this.centreTitle = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeModel = Provider.of<ThemeModel>(context);

    return AppBar(
      title: title,
      automaticallyImplyLeading: false,
      backgroundColor: themeModel.accentColor,
      actions: actions,
      leading: leading,
      bottom: bottom,
      centerTitle: centreTitle,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
