import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/screens/kyc/providers/kyc_notifier.dart';
import 'package:tourist/widgets/bounce.dart';

class KycDocumentTypeSelection extends StatelessWidget {
  const KycDocumentTypeSelection({super.key});

  @override
  Widget build(BuildContext context) {
    final themeModel = context.read<ThemeModel>();

    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        color: themeModel.secondBackgroundColor,
      ),
      child: Column(
        children: [
          Text(
            "Your document photo helps us prove your identity. It should match the information you have provided in the previous steps.",
            style: themeModel.theme.textTheme.bodyMedium?.copyWith(
              color: themeModel.thirdTextColor,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),
          ...DocumentType.values.map(
            (documentType) => Bounce(
              onPressed: () =>
                  context.read<KycNotifier>().setDocumentType(documentType),
              child: Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: themeModel.backgroundColor,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  children: [
                    Icon(
                      documentType.iconData,
                      size: 25,
                      color: themeModel.secondTextColor,
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          documentType.title,
                          style: themeModel.theme.textTheme.displayMedium,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward,
                      size: 25,
                      color: themeModel.secondTextColor,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
