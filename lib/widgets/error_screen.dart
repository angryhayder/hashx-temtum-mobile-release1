import 'package:tourist/common/theme_model.dart';
import 'package:tourist/widgets/buttons/default_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class ErrorScreen extends StatelessWidget {
  final void Function() onReload;
  const ErrorScreen({super.key, required this.onReload});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;
    final themeModel = Provider.of<ThemeModel>(context);

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            "assets/images/error.svg",
            height: isPortrait ? width * 0.4 : height * 0.3,
          ),
          Padding(
            padding: const EdgeInsets.only(top: 10, bottom: 10),
            child: Text(
              "There is an error!",
              style: themeModel.theme.textTheme.headlineSmall!.apply(
                color: Colors.red,
              ),
            ),
          ),
          DefaultButton(
            height: 40,
            color: Colors.red,
            onPressed: onReload,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.refresh),
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 5),
                  child: Text(
                    "Reload",
                    style: themeModel.theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
