import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/models/document.dart';
import 'package:tourist/utils/constants.dart';
import 'package:tourist/screens/kyc/providers/kyc_notifier.dart';
import 'package:tourist/screens/kyc/views/document_scan_screen.dart';
import 'package:tourist/widgets/buttons/default_button.dart';

class KycScanId extends StatefulWidget {
  const KycScanId({super.key});

  @override
  State<KycScanId> createState() => KycScanIdState();
}

class KycScanIdState extends State<KycScanId>
    with AutomaticKeepAliveClientMixin {
  late Document document;

  @override
  void initState() {
    final kycNotifier = context.read<KycNotifier>();

    if (kycNotifier.documentType == DocumentType.nationalId) {
      document = NationalId();
    } else if (kycNotifier.documentType == DocumentType.passport) {
      document = Passport();
    } else {
      document = DriverLicence();
    }
    super.initState();
  }

  bool get isValid {
    if (document is Passport) {
      return (document as Passport).image != null;
    } else if (document is NationalId) {
      return (document as NationalId).frontSide != null &&
          (document as NationalId).backSide != null;
    } else {
      return (document as DriverLicence).frontSide != null &&
          (document as DriverLicence).backSide != null;
    }
  }

  void submit() {
    final kycNotifier = context.read<KycNotifier>();
    kycNotifier.setDocument(document);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final themeModel = context.read<ThemeModel>();

    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        color: themeModel.secondBackgroundColor,
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            Text(
              "Have a final check if all models is clearly visible and that it matches the information you have  entered in previous steps.",
              style: themeModel.theme.textTheme.bodyMedium?.copyWith(
                color: themeModel.thirdTextColor,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            if (document is NationalId) ...[
              _FileCard(
                title: "Front Side",
                asset: "assets/images/national_id_front.svg",
                hint: "Tap to capture Front Side",
                file: (document as NationalId).frontSide,
                onPressed: () async {
                  final file =
                      await Navigator.of(
                            context,
                            rootNavigator: true,
                          ).pushNamed(DocumentScanScreen.routeName)
                          as CroppedFile?;

                  if (file != null) {
                    setState(() {
                      (document as NationalId).frontSide = File(file.path);
                    });
                  }
                },
              ),
              const SizedBox(height: 20),
              _FileCard(
                title: "Back Side",
                asset: "assets/images/national_id_back.svg",
                hint: "Tap to capture Back Side",
                file: (document as NationalId).backSide,
                onPressed: () async {
                  final file =
                      await Navigator.of(
                            context,
                            rootNavigator: true,
                          ).pushNamed(DocumentScanScreen.routeName)
                          as CroppedFile?;

                  if (file != null) {
                    setState(() {
                      (document as NationalId).backSide = File(file.path);
                    });
                  }
                },
              ),
            ] else if (document is Passport) ...[
              _FileCard(
                title: "Passport",
                asset: "assets/images/national_id_front.svg",
                hint: "Tap to capture Passport",
                file: (document as Passport).image,
                onPressed: () async {
                  final file =
                      await Navigator.of(
                            context,
                            rootNavigator: true,
                          ).pushNamed(DocumentScanScreen.routeName)
                          as CroppedFile?;

                  if (file != null) {
                    setState(() {
                      (document as Passport).image = File(file.path);
                    });
                  }
                },
              ),
            ] else ...[
              _FileCard(
                title: "Front Side",
                asset: "assets/images/national_id_front.svg",
                hint: "Tap to capture Front Side",
                file: (document as DriverLicence).frontSide,
                onPressed: () async {
                  final file =
                      await Navigator.of(
                            context,
                            rootNavigator: true,
                          ).pushNamed(DocumentScanScreen.routeName)
                          as CroppedFile?;

                  if (file != null) {
                    setState(() {
                      (document as DriverLicence).frontSide = File(file.path);
                    });
                  }
                },
              ),
              const SizedBox(height: 20),
              _FileCard(
                title: "Back Side",
                asset: "assets/images/national_id_back.svg",
                hint: "Tap to capture Back Side",
                file: (document as DriverLicence).backSide,
                onPressed: () async {
                  final file =
                      await Navigator.of(
                            context,
                            rootNavigator: true,
                          ).pushNamed(DocumentScanScreen.routeName)
                          as CroppedFile?;

                  if (file != null) {
                    setState(() {
                      (document as DriverLicence).backSide = File(file.path);
                    });
                  }
                },
              ),
            ],
            const SizedBox(height: 20),
            DefaultButton(
              onPressed: isValid ? submit : null,
              color: isValid ? null : themeModel.thirdTextColor,
              height: 45,
              width: 200,
              child: const Text("Next Step"),
            ),
          ],
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}

class _FileCard extends StatelessWidget {
  final String title;
  final String asset;
  final File? file;
  final void Function() onPressed;
  final String hint;
  const _FileCard({
    required this.title,
    required this.asset,
    required this.file,
    required this.onPressed,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              title,
              style: themeModel.theme.textTheme.displayMedium?.copyWith(
                color: themeModel.thirdTextColor,
              ),
              textAlign: TextAlign.center,
            ),

            if (file != null)
              SizedBox(
                height: 32,
                child: ElevatedButton(
                  onPressed: onPressed,
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    backgroundColor: Constants.colorPrimaryDark,
                  ),
                  child: Text(
                    "Scan again",
                    style: themeModel.theme.textTheme.bodySmall?.copyWith(
                      color: Constants.colorWhite,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 200,
          width: double.infinity,
          child: file != null
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: Image.file(
                    file!,
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                  ),
                )
              : InkWell(
                  onTap: onPressed,
                  child: Stack(
                    children: [
                      SvgPicture.asset(
                        asset,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.fitWidth,
                      ),
                      Container(
                        height: double.infinity,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Constants.colorWhite.withValues(alpha: 0.6),
                        ),
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.camera_alt_outlined,
                                size: 48,
                                color: Constants.colorPrimary,
                              ),
                              Text(
                                hint,
                                style: TextStyle(
                                  color: Constants.colorPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}
