import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/models/personal_information/personal_information.dart';
import 'package:tourist/screens/kyc/providers/kyc_notifier.dart';
import 'package:tourist/widgets/buttons/default_button.dart';
import 'package:tourist/widgets/text_fields/default_text_field.dart';

class KycPersonalInformationForm extends StatefulWidget {
  const KycPersonalInformationForm({super.key});

  @override
  State<KycPersonalInformationForm> createState() =>
      _KycPersonalInformationFormState();
}

class _KycPersonalInformationFormState extends State<KycPersonalInformationForm>
    with AutomaticKeepAliveClientMixin {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();

  DateTime? birthDay;
  Country? country;
  Gender? gender;

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();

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

  Future<void> selectBirthday() async {
    FocusScope.of(context).unfocus();
    final today = DateTime.now();
    final eighteenYearsAgo = DateTime(today.year - 18, today.month, today.day);

    final date = await showDatePicker(
      context: context,
      firstDate: DateTime(1900),
      lastDate: eighteenYearsAgo,
    );

    if (date != null) setState(() => birthDay = date);
  }

  bool get isValid =>
      birthDay != null &&
      gender != null &&
      country != null &&
      firstNameController.text.trim().isNotEmpty &&
      lastNameController.text.trim().isNotEmpty;

  void submit() {
    final kycNotifier = context.read<KycNotifier>();

    final personalInformation = PersonalInformation(
      firstName: firstNameController.text.trim(),
      lastName: lastNameController.text.trim(),
      birthDay: birthDay!.toUtc().toIso8601String(),
      gender: gender!,
      nationality: country!.name,
    );

    kycNotifier.setPersonalInformation(personalInformation);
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
                const SizedBox(height: 30),
                _InputCard(
                  onPressed: selectBirthday,
                  title: birthDay != null
                      ? DateFormat("yyyy-MM- dd").format(birthDay!)
                      : null,
                  hint: "Birth date",
                  iconData: Icons.calendar_month,
                ),
                const SizedBox(height: 10),
                DropdownButton(
                  itemHeight: 60,
                  isExpanded: true,
                  hint: Text(
                    "Gender",
                    style: themeModel.theme.textTheme.bodyMedium?.copyWith(
                      color: themeModel.secondTextColor,
                    ),
                  ),
                  value: gender,
                  items: Gender.values
                      .map(
                        (e) => DropdownMenuItem(
                          value: e,
                          child: Text(
                            e.title,
                            style: themeModel.theme.textTheme.bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (gender) => setState(() => this.gender = gender!),
                  underline: Container(
                    height: 1,
                    width: double.infinity,
                    color: themeModel.secondTextColor,
                  ),
                ),
                const SizedBox(height: 20),
                _InputCard(
                  onPressed: selectCountry,
                  title: country?.name,
                  hint: "Country",
                  iconData: Icons.public_outlined,
                ),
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
