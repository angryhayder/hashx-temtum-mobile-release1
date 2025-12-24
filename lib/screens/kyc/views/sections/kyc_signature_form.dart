import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';
import 'package:signature/signature.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/models/signature_information/signature_information.dart';
import 'package:tourist/screens/kyc/providers/kyc_notifier.dart';
import 'package:tourist/screens/kyc/views/kyc_success_screen.dart';
import 'package:tourist/services/auth_service.dart';
import 'package:tourist/utils/toast_utils.dart';
import 'package:tourist/widgets/buttons/default_button.dart';
import 'package:tourist/widgets/dialogs/loading_dialog.dart';
import 'package:tourist/widgets/text_fields/default_text_field.dart';
import 'package:tourist/models/app_exception.dart';

class KycSignatureForm extends StatefulWidget {
  const KycSignatureForm({super.key});

  @override
  State<KycSignatureForm> createState() => _KycSignatureFormState();
}

class _KycSignatureFormState extends State<KycSignatureForm>
    with AutomaticKeepAliveClientMixin {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();

  final signatureController = SignatureController(
    penStrokeWidth: 2,
    penColor: Colors.black,
    exportBackgroundColor: Colors.white,
  );

  @override
  void initState() {
    signatureController.addListener(() => setState(() {}));
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    signatureController.dispose();
  }

  bool get isValid =>
      firstNameController.text.trim().isNotEmpty &&
      lastNameController.text.trim().isNotEmpty &&
      signatureController.isNotEmpty;

  Future<void> submit() async {
    final signature = await signatureController.toPngBytes(
      height: 666,
      width: 1000,
    );
    if (!mounted) return;

    final signatureInformation = SignatureInformation(
      firstName: firstNameController.text.trim(),
      lastName: lastNameController.text.trim(),
      date: DateTime.now().toIso8601String(),
    );
    final kycNotifer = context.read<KycNotifier>();

    kycNotifer.setSignatureInformation(signatureInformation, signature!);

    try {
      LoadingDialog.create(context);

      final authService = GetIt.I.get<AuthService>();

      await authService.submitKyc(
        personalInformation: kycNotifer.personalInformation!,
        addressInformation: kycNotifer.addressInformation!,
        financialInformation: kycNotifer.financialInformation!,
        documentType: kycNotifer.documentType!,
        document: kycNotifer.document!,
        signatureInformation: signatureInformation,
        signature: signature,
        proofOfAddress: kycNotifer.proofOfAddress!,
      );

      if (mounted) {
        Navigator.pop(context);

        Navigator.of(
          context,
          rootNavigator: true,
        ).pushReplacementNamed(KycSuccessScreen.routeName);
      }
    } catch (e) {
      ToastUtils.show(
        e is SocketException
            ? "Unable to reach the server. Check your internet connection!"
            : e is AppException
            ? e.message
            : "Unknown error!",
      );
      if (mounted) Navigator.pop(context);
    } finally {}
  }

  @override
  @override
  Widget build(BuildContext context) {
    super.build(context);
    final themeModel = context.watch<ThemeModel>();

    final width = MediaQuery.of(context).size.width - 40;

    return GestureDetector(
      onTap: FocusScope.of(context).unfocus,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          color: themeModel.secondBackgroundColor,
        ),
        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              DefaultTextField(
                controller: firstNameController,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.name,
                labelText: "First Name",
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 20),
              DefaultTextField(
                controller: lastNameController,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.name,
                labelText: "Last Name",
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 40),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Signature:",
                  style: themeModel.theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: SizedBox(
                  height: width * 2 / 3,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Signature(
                          controller: signatureController,
                          height: width * 2 / 3,
                          backgroundColor: themeModel.backgroundColor,
                        ),
                      ),
                      Positioned(
                        top: 0,
                        right: 0,
                        child: IconButton(
                          onPressed: () => signatureController.clear(),
                          icon: const Icon(Icons.clear, color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
              DefaultButton(
                onPressed: isValid ? submit : null,
                color: isValid ? null : themeModel.thirdTextColor,
                height: 45,
                width: 200,
                child: const Text("Finish Verification"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
