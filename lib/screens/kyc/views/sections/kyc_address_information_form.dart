import 'package:country_picker/country_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/models/address_information/address_information.dart';
import 'package:tourist/screens/kyc/providers/kyc_notifier.dart';
import 'package:tourist/widgets/buttons/default_button.dart';
import 'package:tourist/widgets/text_fields/default_text_field.dart';

class KycAddressInformationForm extends StatefulWidget {
  const KycAddressInformationForm({super.key});

  @override
  State<KycAddressInformationForm> createState() =>
      _KycAddressInformationFormState();
}

class _KycAddressInformationFormState extends State<KycAddressInformationForm>
    with AutomaticKeepAliveClientMixin {
  final streetNameController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final postalCodeController = TextEditingController();

  Country? country;

  PlatformFile? file;

  @override
  void dispose() {
    streetNameController.dispose();
    cityController.dispose();
    stateController.dispose();
    postalCodeController.dispose();
    super.dispose();
  }

  void selectCountry() {
    FocusScope.of(context).unfocus();

    final themeModel = context.read<ThemeModel>();

    showCountryPicker(
      context: context,
      showPhoneCode: false,
      countryListTheme: CountryListThemeData(
        backgroundColor: themeModel.secondBackgroundColor,
      ),
      onSelect: (country) => setState(() => this.country = country),
    );
  }

  Future<void> selectFile() async {
    FocusScope.of(context).unfocus();

    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowedExtensions: ["pdf"],
      type: FileType.custom,
    );

    if (result != null) {
      setState(() {
        file = result.files.single;
      });
    }
  }

  bool get isValid =>
      file != null &&
      country != null &&
      streetNameController.text.trim().isNotEmpty &&
      cityController.text.trim().isNotEmpty &&
      stateController.text.trim().isNotEmpty &&
      postalCodeController.text.trim().isNotEmpty;

  void submit() {
    final kycNotifier = context.read<KycNotifier>();

    final addressInformation = AddressInformation(
      streetName: streetNameController.text.trim(),
      city: cityController.text.trim(),
      state: stateController.text.trim(),
      postalCode: postalCodeController.text.trim(),
      country: country!.name,
    );

    kycNotifier.setAddressInformation(addressInformation, file);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final themeModel = context.watch<ThemeModel>();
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
          child: SafeArea(
            top: false,
            child: Column(
              children: [
                DefaultTextField(
                  controller: streetNameController,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.name,
                  labelText: "Street name",
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 20),
                DefaultTextField(
                  controller: cityController,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.name,
                  labelText: "City",
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 20),
                DefaultTextField(
                  controller: stateController,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.name,
                  labelText: "State",
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 20),
                DefaultTextField(
                  controller: postalCodeController,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.text,
                  labelText: "Postal Code",
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 30),
                _InputCard(
                  onPressed: selectCountry,
                  title: country?.name,
                  hint: "Country",
                  iconData: Icons.public_outlined,
                ),
                const SizedBox(height: 30),
                _InputCard(
                  onPressed: selectFile,
                  title: file?.name,
                  hint: "Proof of address",
                  iconData: Icons.upload_file,
                ),
                const SizedBox(height: 30),
                const SizedBox(height: 60),
                DefaultButton(
                  width: 250,
                  height: 45,
                  color: isValid ? null : themeModel.thirdTextColor,
                  onPressed: isValid ? submit : null,
                  child: const Text("Next Step"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}

class _InputCard extends StatelessWidget {
  final String? title;
  final String hint;
  final IconData iconData;
  final void Function() onPressed;
  const _InputCard({
    required this.title,
    required this.hint,
    required this.iconData,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: onPressed,
      child: Column(
        children: [
          Row(
            children: [
              if (title != null)
                Expanded(
                  child: Text(
                    title!,
                    style: themeModel.theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )
              else
                Expanded(
                  child: Text(
                    hint,
                    style: themeModel.theme.textTheme.bodyMedium?.copyWith(
                      color: themeModel.secondTextColor,
                    ),
                  ),
                ),
              const SizedBox(width: 10),
              Icon(iconData, size: 22, color: themeModel.secondTextColor),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            height: 1,
            color: themeModel.secondTextColor,
          ),
        ],
      ),
    );
  }
}
