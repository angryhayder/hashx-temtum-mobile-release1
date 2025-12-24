import 'package:flutter/cupertino.dart';
import 'package:tourist/utils/constants.dart';

class HeadingWidget extends StatelessWidget {
  String heading;

  HeadingWidget(this.heading, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      heading,
      style: const TextStyle(
        color: Constants.colorBlack,
        fontWeight: FontWeight.w700,
        fontSize: 18,
      ),
    );
  }
}
