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
    final String backgroundAsset = cardBackgrounds[
    widget.index % cardBackgrounds.length]; // wraps around if index > 4
    final themeModel = Provider.of<ThemeModel>(context);

    return Bounce(
      onPressed: widget.onPressed,
      child: InkWell(
        onTap: (){
          widget.onPressed();
        },
        child: Container(
          color: widget.isSelected!=null && widget.isSelected!?Constants.colorSecondary.withValues(alpha: 0.5):null,
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            clipBehavior: Clip.antiAlias,
            margin: const EdgeInsets.symmetric(horizontal: 12,vertical: 8),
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
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Temtum",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),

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
                            const SizedBox(width: 4,),
                            Image.asset("assets/images/logoa.png",width: 60,)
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
        ),
      ),
    );
  }
}
