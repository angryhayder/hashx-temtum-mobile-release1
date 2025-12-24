import 'package:flutter/material.dart';

class RoundedIconButton extends StatelessWidget {
  Widget icon;
  Function onIconClick;

  RoundedIconButton(this.icon, this.onIconClick, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8), // translucent white
        shape: BoxShape
            .circle, // for circular button, or use borderRadius below for rounded rectangle
        // borderRadius: BorderRadius.circular(12), // use this if you want rounded rectangle
      ),
      child: InkWell(
        child: Container(
          padding: const EdgeInsets.all(8),
          child: icon,
        ), // left arrow
        onTap: () {
          onIconClick();
        },
      ),
    );
  }
}
