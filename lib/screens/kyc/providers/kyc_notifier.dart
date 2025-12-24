import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:tourist/models/address_information/address_information.dart';
import 'package:tourist/models/document.dart';
import 'package:tourist/models/financial_information/financial_information.dart';
import 'package:tourist/models/personal_information/personal_information.dart';
import 'package:tourist/models/signature_information/signature_information.dart';

enum DocumentType {
  nationalId(Icons.credit_card_outlined, "National ID"),
  passport(Icons.public_outlined, "Passport"),
  driverLicence(Icons.airport_shuttle_outlined, "Driver’s Licence");

  final IconData iconData;
  final String title;

  const DocumentType(this.iconData, this.title);
}

class KycNotifier with ChangeNotifier {
  PersonalInformation? personalInformation;

  AddressInformation? addressInformation;

  PlatformFile? proofOfAddress;

  FinancialInformation? financialInformation;

  DocumentType? documentType;

  Document? document;

  SignatureInformation? signatureInformation;

  Uint8List? signature;

  final PageController controller = PageController();

  int page = 0;

  KycNotifier() {
    controller.addListener(() {
      final page = controller.page?.toInt() ?? 0;

      this.page = page;
      notifyListeners();
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void goToNextPage() => controller.nextPage(
    duration: const Duration(milliseconds: 200),
    curve: Curves.ease,
  );

  void goToPreviousPage() => controller.previousPage(
    duration: const Duration(milliseconds: 200),
    curve: Curves.ease,
  );

  void setPersonalInformation(PersonalInformation personalInformation) {
    this.personalInformation = personalInformation;
    goToNextPage();
  }

  void setAddressInformation(
    AddressInformation addressInformation,
    PlatformFile? proofOfAddress,
  ) {
    this.addressInformation = addressInformation;
    this.proofOfAddress = proofOfAddress;
    goToNextPage();
  }

  void setFinancialInformation(FinancialInformation financialInformation) {
    this.financialInformation = financialInformation;
    goToNextPage();
  }

  void setDocumentType(DocumentType documentType) {
    this.documentType = documentType;
    goToNextPage();
  }

  void setDocument(Document document) {
    this.document = document;
    goToNextPage();
  }

  void setSignatureInformation(
    SignatureInformation signatureInformation,
    Uint8List signature,
  ) {
    this.signatureInformation = signatureInformation;
    this.signature = signature;
  }
}
