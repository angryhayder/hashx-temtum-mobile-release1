import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:tourist/models/address_information/address_information.dart';
import 'package:tourist/models/document.dart';
import 'package:tourist/models/app_exception.dart';
import 'package:tourist/models/financial_information/financial_information.dart';
import 'package:tourist/models/personal_information/personal_information.dart';
import 'package:tourist/models/signature_information/signature_information.dart';
import 'package:tourist/models/user/user.dart';
import 'package:tourist/screens/kyc/providers/kyc_notifier.dart';
import 'package:tourist/utils/api_client.dart';
import 'package:tourist/utils/endpoints.dart';
import 'package:http/http.dart' as http;
// ignore: depend_on_referenced_packages
import 'package:http_parser/http_parser.dart';

class AuthService {
  Future<String?> register({
    required String email,
    required String phone,
    required String password,
  }) async {
    final body = {"email": email, "phone": phone, "password": password};
    final result = await ApiClient.post(
      Endpoints.register,
      body: body,
      isAuthRequired: false,
    );

    if (result.statusCode == 200) {
      final data = result.headers;

      return data['set-cookie'];
    } else {
      final data = json.decode(result.body) as Map<String, dynamic>;

      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<String?> login({
    required String email,
    required String password,
  }) async {
    final body = {"email": email, "password": password};

    final result = await ApiClient.post(
      Endpoints.login,
      body: body,
      isAuthRequired: false,
    );
    final data = json.decode(result.body) as Map<String, dynamic>;

    if (result.statusCode == 200) {
      return data['result']['access_token'];
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<User?> getUserData() async {
    final result = await ApiClient.get(Endpoints.me, isAuthRequired: true);
    final data = json.decode(result.body);
    if (result.statusCode == 200) {
      return User.fromJson(data['result']);
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  /// DELETE /tourist - deletes the current user account. Requires Authorization.
  Future<void> deleteAccount() async {
    final result = await ApiClient.delete(
      Endpoints.me,
      isAuthRequired: true,
    );
    if (result.statusCode >= 200 && result.statusCode < 300) {
      return;
    }
    final data = json.decode(result.body) as Map<String, dynamic>;
    throw AppException(
      errorCode: result.statusCode,
      message: data['error'] ?? "Failed to delete account",
    );
  }

  Future<void> submitKyc({
    required PersonalInformation personalInformation,
    required AddressInformation addressInformation,
    required FinancialInformation financialInformation,
    required DocumentType documentType,
    required Document document,
    required SignatureInformation signatureInformation,
    required Uint8List signature,
    required PlatformFile proofOfAddress,
  }) async {
    final url = dotenv.env['API_BASE_URL']! + Endpoints.kyc;

    final request = http.MultipartRequest('POST', Uri.parse(url));

    final storage = GetIt.I.get<FlutterSecureStorage>();

    final cookies = await storage.read(key: "cookies");

    if (cookies == null) {
      throw AppException(message: "Unknown Error!");
    }
    request.headers['Cookie'] = cookies;
    request.fields['firstname'] = personalInformation.firstName;
    request.fields['lastname'] = personalInformation.lastName;
    request.fields['birthdate'] = personalInformation.birthDay;
    request.fields['nationality'] = personalInformation.nationality;
    request.fields['gender'] = personalInformation.gender.name;
    request.fields['address1'] = addressInformation.streetName;
    request.fields['city'] = addressInformation.city;
    request.fields['state'] = addressInformation.state;
    request.fields['country'] = addressInformation.country;
    request.fields['zipcode'] = addressInformation.postalCode;
    request.fields['source_of_funds'] = financialInformation.sourceOfFunds.name;
    request.fields['estimated_annual_income'] =
        financialInformation.estimatedAnnualIncome;
    request.fields['document_type'] = "national_id";

    //TODO:REPLACE
    request.fields['jumio_tx_id'] = "aljsdkaklsd";
    //TODO: Send both front and back sides for Passport and National ID
    final bytes = await (document is Passport
        ? document.image!.readAsBytes()
        : document is NationalId
        ? document.frontSide!.readAsBytes()
        : (document as DriverLicence).frontSide!.readAsBytes());

    final filePath = document is Passport
        ? document.image!.path
        : document is NationalId
        ? document.frontSide!.path
        : (document as DriverLicence).frontSide!.path;

    final fileType = filePath.split('.').last;
    request.files.add(
      http.MultipartFile.fromBytes(
        'document_front',
        bytes,
        filename: "document.$fileType",
        contentType: MediaType('image', fileType),
      ),
    );

    request.files.add(
      http.MultipartFile.fromBytes(
        'signature',
        signature,
        filename: "signature.png",
        contentType: MediaType('image', 'png'),
      ),
    );
    final file = File(proofOfAddress.path!);

    request.files.add(
      http.MultipartFile.fromBytes(
        'proof_of_address',
        await file.readAsBytes(),
        filename: "proof_of_address.pdf",
        contentType: MediaType('application', 'pdf'),
      ),
    );

    final response = await request.send();
    final statusCode = response.statusCode;

    final data = json.decode((await http.Response.fromStream(response)).body);

    if (statusCode != 200) {
      throw AppException(
        errorCode: statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }
}
