import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:tourist/utils/constants.dart';
import 'package:tourist/widgets/bounce.dart';
import '../../../common/theme_model.dart';

class DebitCard extends StatefulWidget {
  final int index;
  final String id;
  final String lastDigit;
  final void Function() onPressed;
  final bool? isSelected;

  DebitCard({
    required this.index,
    required this.id,
    required this.lastDigit,
    required this.onPressed,
    this.isSelected,
    Key? key,
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() => _DebitCardState();
}

class _DebitCardState extends State<DebitCard> {
  // List of SVG backgrounds
  final List<String> cardBackgrounds = [
    "assets/icons/card.svg",
    "assets/icons/card2.svg",
    "assets/icons/card3.svg",
    "assets/icons/card4.svg",
    "assets/icons/card5.svg",
  ];

  @override
  Widget build(BuildContext context) {
    // Ensure index is safe
    final String backgroundAsset =
        cardBackgrounds[widget.index %
            cardBackgrounds.length]; // wraps around if index > 4
    final themeModel = Provider.of<ThemeModel>(context);

    return Bounce(
      onPressed: widget.onPressed,
      child: InkWell(
        onTap: () {
          widget.onPressed();
        },
        child: Stack(
          children: [
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              clipBehavior: Clip.antiAlias,
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: SizedBox(
                height: 200,
                child: Stack(
                  children: [
                    // Dynamic SVG background
                    SvgPicture.asset(
                      backgroundAsset,
                      fit: BoxFit.fill,
                      width: double.infinity,
                      height: double.infinity,
                    ),

                    // Example content
                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Temtum",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                              ),

                              // if(widget.isSelected!=null && widget.isSelected!)
                              //   Container(
                              //     decoration: BoxDecoration(
                              //       color: Colors.green,
                              //       borderRadius: BorderRadius.circular(8),
                              //       border: Border.all(color: Constants.colorWhite,width: 1)
                              //     ),
                              //     padding: EdgeInsets.symmetric(horizontal: 8,vertical: 2),
                              //     child: Text("Selected",style: TextStyle(color: Constants.colorWhite,fontSize: 12,fontWeight: FontWeight.w600),),
                              //   ),

                              // if (widget.isSelected != null)
                              //   Radio<bool>(
                              //     materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              //     value: true,
                              //     groupValue: widget.isSelected, // bool
                              //     onChanged: (_) => widget.onPressed(),
                              //     fillColor: MaterialStateProperty.resolveWith((states) {
                              //       // selected color
                              //       if (states.contains(MaterialState.selected)) {
                              //         return Constants.colorWhite;        // keep white if you want white when selected
                              //       }
                              //       // UNSELECTED color
                              //       return Constants.colorWhite;          // <- make unselected white
                              //     }),
                              //   )
                            ],
                          ),
                          Spacer(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const SizedBox(width: 4),
                              Image.asset("assets/images/logoa.png", width: 60),
                            ],
                          ),
                          const Spacer(),
                          Text(
                            "**** **** **** ${widget.lastDigit}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              letterSpacing: 2,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "CUSTOMER NAME",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                "03/24",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 0,
              right: 6,
              child: widget.isSelected != null && widget.isSelected!
                  ? Container(
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: Constants.colorWhite,
                          width: 1,
                        ),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      child: Text(
                        "Selected",
                        style: TextStyle(
                          color: Constants.colorWhite,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    )
                  : SizedBox(),
            ),
          ],
        ),
      ),
    );
  }
}

class FoldedBadge extends StatelessWidget {
  final String text;
  final Color color;
  final Color textColor;
  final double height;
  final double foldWidth;

  const FoldedBadge({
    super.key,
    required this.text,
    this.color = Colors.green,
    this.textColor = Colors.white,
    this.height = 28,
    this.foldWidth = 12,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Left rectangle part
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            color: color,
            alignment: Alignment.center,
            child: Text(
              text,
              style: TextStyle(
                color: textColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          // Right folded part
          ClipPath(
            clipper: _FoldClipper(),
            child: Container(
              width: foldWidth,
              height: height,
              color: _darken(color, .15),
            ),
          ),
        ],
      ),
    );
  }

  Color _darken(Color c, double amount) {
    final hsl = HSLColor.fromColor(c);
    return hsl
        .withLightness((hsl.lightness - amount).clamp(0.0, 1.0))
        .toColor();
  }
}

class _FoldClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    return Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, size.height / 2)
      ..lineTo(0, size.height)
      ..close();
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
