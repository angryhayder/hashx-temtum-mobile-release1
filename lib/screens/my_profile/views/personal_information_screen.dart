import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:tourist/screens/authentication/providers/auth_notifier.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/models/personal_information/personal_information.dart';
import 'package:tourist/widgets/text_fields/default_text_field.dart';

class PersonalInformationScreen extends StatefulWidget {
  static const routeName = "/personal-information";
  const PersonalInformationScreen({super.key});

  @override
  State<PersonalInformationScreen> createState() =>
      _PersonalInformationScreenState();
}

class _PersonalInformationScreenState extends State<PersonalInformationScreen> {
  ///Personal information
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  DateTime? birthDay;
  String? nationality;
  Gender? gender;

  ///Address information
  final streetNameController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final postalCodeController = TextEditingController();
  String? country;

  ///Financial information
  String? sourceOfFunds;
  String? estimatedAnnualIncome;

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    streetNameController.dispose();
    cityController.dispose();
    stateController.dispose();
    postalCodeController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    final auth = context.read<Auth>();

    final user = auth.user!;

    ///Personal information
    firstNameController.text = user.firstname ?? "";
    lastNameController.text = user.lastname ?? "";
    birthDay = DateTime.parse(user.birthdate!);
    nationality = user.nationality;
    gender = user.gender;

    ///Address information
    streetNameController.text = user.address1 ?? "";
    cityController.text = user.city ?? "";
    stateController.text = user.state ?? "";
    postalCodeController.text = user.zipcode?.toString() ?? "";
    country = user.country;

    ///Financial information
    sourceOfFunds = user.sourceOfFunds;
    estimatedAnnualIncome = user.estimatedAnnualIncome;
  }

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              elevation: 0,
              backgroundColor: themeModel.backgroundColor,
              pinned: true,
              floating: false,
              snap: false,
              centerTitle: true,
              // Height when expanded
              expandedHeight: 220,
              // Back button
              leading: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: Icon(Icons.arrow_back_ios, color: themeModel.accentColor, size: 20),
              ),
              // Collapsed title (appears automatically when collapsed)
              title: Text(
                "Personal information",
                style: themeModel.theme.textTheme.titleMedium?.copyWith(
                  color: themeModel.accentColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
              // Pretty collapse/expand header
              flexibleSpace: FlexibleSpaceBar(
                collapseMode: CollapseMode.parallax,
                background: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 56, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Big title (visible when expanded)
                        Text(
                          "Personal information",
                          textAlign: TextAlign.center,
                          style: themeModel.theme.textTheme.displayLarge?.copyWith(
                            color: themeModel.accentColor,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text(
                            "We get your personal information from the verification process. If you want to make changes on your personal information, contact our support.",
                            textAlign: TextAlign.center,
                            style: themeModel.theme.textTheme.bodyMedium?.copyWith(
                              color: const Color(0xFF485068),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Nice rounded top edge for the scrollable body
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
              ),
              systemOverlayStyle: SystemUiOverlayStyle(
                statusBarIconBrightness:Brightness.light,
                statusBarBrightness: Brightness.light,
              ),
            ),
          ];
        },

        body: GestureDetector(
          onTap: FocusScope.of(context).unfocus,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              color: themeModel.secondBackgroundColor,
            ),
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: SafeArea(
                top: false,
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Personal information",
                        style: themeModel.theme.textTheme.bodyMedium
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                    ),
                    DefaultTextField(
                      enabled: false,
                      controller: firstNameController,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.name,
                      labelText: "First Name",
                    ),
                    const SizedBox(height: 20),
                    DefaultTextField(
                      enabled: false,
                      controller: lastNameController,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.name,
                      labelText: "Last Name",
                    ),
                    const SizedBox(height: 30),
                    _InputCard(
                      title: "Birth date",
                      value: birthDay != null
                          ? DateFormat("yyyy-MM-dd").format(birthDay!)
                          : null,
                      hint: "Not provided",
                      iconData: Icons.calendar_month,
                    ),
                    const SizedBox(height: 30),
                    _InputCard(
                      title: "Nationality",
                      value: nationality,
                      hint: "Not provided",
                      iconData: Icons.public_outlined,
                    ),
                    const SizedBox(height: 30),
                    _InputCard(
                      title: "Gender",
                      value: gender?.title,
                      hint: "Not provided",
                      iconData: gender == Gender.female ? Icons.woman : Icons.man,
                    ),
                    Container(
                      padding: const EdgeInsets.only(top: 30),
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Address information",
                        style: themeModel.theme.textTheme.bodyMedium
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                    ),
                    DefaultTextField(
                      enabled: false,
                      controller: streetNameController,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.name,
                      labelText: "Street name",
                    ),
                    const SizedBox(height: 20),
                    DefaultTextField(
                      enabled: false,
                      controller: cityController,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.name,
                      labelText: "City",
                    ),
                    const SizedBox(height: 20),
                    DefaultTextField(
                      enabled: false,
                      controller: stateController,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.name,
                      labelText: "State",
                    ),
                    const SizedBox(height: 20),
                    DefaultTextField(
                      enabled: false,
                      controller: postalCodeController,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.text,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      labelText: "Postal Code",
                    ),
                    const SizedBox(height: 30),
                    _InputCard(
                      title: "Country",
                      value: country,
                      hint: "Not provided",
                      iconData: Icons.public_outlined,
                    ),
                    Container(
                      padding: const EdgeInsets.only(top: 30),
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Financial information",
                        style: themeModel.theme.textTheme.bodyMedium
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                    ),
                    const SizedBox(height: 20),
                    _InputCard(
                      title: "Estimated annual income",
                      value: estimatedAnnualIncome,
                      hint: "Not provided",
                      iconData: Icons.attach_money,
                    ),
                    const SizedBox(height: 30),
                    _InputCard(
                      title: "Source of funds",
                      value: sourceOfFunds,
                      hint: "Not provided",
                      iconData: Icons.payments_outlined,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

}

class _AppBar extends StatelessWidget {
  const _AppBar();

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: 50,
                child: IconButton(
                  onPressed: Navigator.of(context).pop,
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
                    "Personal information",
                    style: themeModel.theme.textTheme.displayLarge
                        ?.copyWith(color: themeModel.accentColor),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(width: 50),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              "We get your personal information from the verification process. If you want to make changes on your personal information, contact our support.",
              style: themeModel.theme.textTheme.bodyMedium
                  ?.copyWith(color: const Color(0xFF485068)),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _InputCard extends StatelessWidget {
  final String title;
  final String? value;
  final String hint;
  final IconData iconData;
  const _InputCard({
    required this.title,
    required this.value,
    required this.hint,
    required this.iconData,
  });

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: themeModel.theme.textTheme.bodySmall?.copyWith(
            color: themeModel.textColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 5),
        Row(
          children: [
            if (value != null)
              Expanded(
                child: Text(
                  value!,
                  style: themeModel.theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: themeModel.secondTextColor,
                  ),
                ),
              )
            else
              Expanded(
                child: Text(
                  hint,
                  style: themeModel.theme.textTheme.bodyMedium
                      ?.copyWith(color: themeModel.secondTextColor),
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
    );
  }
}
