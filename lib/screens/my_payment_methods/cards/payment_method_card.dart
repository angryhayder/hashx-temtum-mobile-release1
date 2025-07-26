import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/data/payment_method/payment_method.dart';
import 'package:tourist/widgets/bounce.dart';

class PaymentMethodCard extends StatelessWidget {
  final bool? isSelected;
  final PaymentMethod paymentMethod;
  final void Function() onPressed;
  const PaymentMethodCard({super.key, required this.paymentMethod, required this.isSelected, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final themeModel = Provider.of<ThemeModel>(context);
    return Bounce(
      onPressed: onPressed,
      child: Container(
        height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: themeModel.secondBackgroundColor,
          border: isSelected ?? false ? Border.all(width: 2, color: themeModel.accentColor) : null,
        ),
        margin: const EdgeInsets.only(left: 20, right: 20, bottom: 10),
        padding: const EdgeInsets.only(top: 30, bottom: 30, left: 30, right: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Row(
                children: [
                  SvgPicture.asset("assets/images/sim.svg", height: 30),
                  const Spacer(),
                  SvgPicture.asset("assets/images/mastercard.svg", height: 30),
                  const SizedBox(width: 10),
                  SvgPicture.asset("assets/images/visa.svg", height: 30),
                ],
              ),
            ),
            if (isSelected != null)
              Radio(
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                value: isSelected!,
                groupValue: true,
                onChanged: (_) => onPressed(),
                activeColor: themeModel.accentColor,
              ),
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      decoration:
                          BoxDecoration(color: themeModel.backgroundColor, borderRadius: BorderRadius.circular(15)),
                      child: Text(
                        "**** **** **** ${paymentMethod.last4}",
                        style: themeModel.theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
