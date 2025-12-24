import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/screens/kyc/providers/kyc_notifier.dart';
import 'package:tourist/screens/kyc/views/sections/kyc_address_information_form.dart';
import 'package:tourist/screens/kyc/views/sections/kyc_document_type_selection.dart';
import 'package:tourist/screens/kyc/views/sections/kyc_financial_information_form.dart';
import 'package:tourist/screens/kyc/views/sections/kyc_personal_information_form.dart';
import 'package:tourist/screens/kyc/views/sections/kyc_scan_id.dart';
import 'package:tourist/screens/kyc/views/sections/kyc_signature_form.dart';
import 'package:tuple/tuple.dart';

class KycScreen extends StatelessWidget {
  static const routeName = "/kyc";
  const KycScreen({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (context) => KycNotifier(),
    child: const _KycScreen(),
  );
}

class _KycScreen extends StatefulWidget {
  const _KycScreen();

  @override
  State<_KycScreen> createState() => __KycScreenState();
}

class __KycScreenState extends State<_KycScreen> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: FocusScope.of(context).unfocus,
      child: Scaffold(
        body: Column(
          children: [
            const _AppBar(),
            const SizedBox(height: 20),
            Expanded(
              child: PageView(
                scrollDirection: Axis.horizontal,
                physics: const NeverScrollableScrollPhysics(),
                controller: context.read<KycNotifier>().controller,
                children: const [
                  KycPersonalInformationForm(),
                  KycAddressInformationForm(),
                  KycFinancialInformationForm(),
                  KycDocumentTypeSelection(),
                  KycScanId(),
                  KycSignatureForm(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AppBar extends StatelessWidget {
  const _AppBar();

  @override
  Widget build(BuildContext context) {
    return Selector<KycNotifier, Tuple2<int, String>>(
      selector: (context, kycNotifier) {
        late String title;

        switch (kycNotifier.page) {
          case 0:
            title = "Personal Information";
            break;
          case 1:
            title = "Address Verification";
            break;
          case 2:
            title = "Financial Information";
            break;
          case 3:
            title = "Document Verification";
            break;
          case 4:
            switch (kycNotifier.documentType) {
              case DocumentType.nationalId:
                title = "National ID Scan";
                break;
              case DocumentType.passport:
                title = "Passport Scan";
                break;
              default:
                title = "Driver’s Licence Scan";
            }
            break;

          default:
            title = "Signature";
        }

        return Tuple2(kycNotifier.page, title);
      },
      builder: (context, data, _) {
        final page = data.item1;
        final title = data.item2;

        final themeModel = context.watch<ThemeModel>();

        return SafeArea(
          bottom: false,
          child: Column(
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 50,
                    child: page == 0
                        ? const SizedBox()
                        : IconButton(
                            onPressed: () =>
                                context.read<KycNotifier>().goToPreviousPage(),
                            icon: Icon(
                              Icons.arrow_back_ios,
                              color: themeModel.accentColor,
                              size: 20,
                            ),
                          ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: Text(
                        title,
                        style: themeModel.theme.textTheme.displayLarge
                            ?.copyWith(color: themeModel.accentColor),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  const SizedBox(width: 50),
                ],
              ),
              const SizedBox(height: 10),
              Center(
                child: SizedBox(
                  width: 200,
                  child: LinearProgressIndicator(
                    value: (page + 1) / 6,
                    backgroundColor: themeModel.secondTextColor,
                    color: themeModel.accentColor,
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }
}
