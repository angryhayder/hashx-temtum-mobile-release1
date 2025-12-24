import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/models/financial_information/financial_information.dart';
import 'package:tourist/screens/kyc/providers/kyc_notifier.dart';
import 'package:tourist/widgets/buttons/default_button.dart';

class KycFinancialInformationForm extends StatefulWidget {
  const KycFinancialInformationForm({super.key});

  @override
  State<KycFinancialInformationForm> createState() =>
      _KycFinancialInformationFormState();
}

class _KycFinancialInformationFormState
    extends State<KycFinancialInformationForm>
    with AutomaticKeepAliveClientMixin {
  SourceOfFunds? sourceOfFunds;
  String? estimatedAnnualIncome;

  final estimatedAnnualIncomes = [
    "\$0-\$10,000",
    "\$10,000-\$50,000",
    "\$50,000-\$100,000",
    "\$100,000-\$250,000",
    "Above \$250,000",
  ];

  void submit() {
    final kycNotifier = context.read<KycNotifier>();

    final financialInformation = FinancialInformation(
      sourceOfFunds: sourceOfFunds!,
      estimatedAnnualIncome: estimatedAnnualIncome!,
    );

    kycNotifier.setFinancialInformation(financialInformation);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final themeModel = context.watch<ThemeModel>();

    bool isValid = sourceOfFunds != null && estimatedAnnualIncome != null;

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
                DropdownButton(
                  itemHeight: 60,
                  isExpanded: true,
                  hint: Text(
                    "Source of funds",
                    style: themeModel.theme.textTheme.bodyMedium?.copyWith(
                      color: themeModel.secondTextColor,
                    ),
                  ),
                  value: sourceOfFunds,
                  items: SourceOfFunds.values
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
                  onChanged: (sourceOfFunds) =>
                      setState(() => this.sourceOfFunds = sourceOfFunds!),
                  underline: Container(
                    height: 1,
                    width: double.infinity,
                    color: themeModel.secondTextColor,
                  ),
                ),
                const SizedBox(height: 20),
                DropdownButton(
                  itemHeight: 60,
                  isExpanded: true,
                  hint: Text(
                    "Estimated annual income",
                    style: themeModel.theme.textTheme.bodyMedium?.copyWith(
                      color: themeModel.secondTextColor,
                    ),
                  ),
                  value: estimatedAnnualIncome,
                  items: estimatedAnnualIncomes
                      .map(
                        (e) => DropdownMenuItem(
                          value: e,
                          child: Text(
                            e,
                            style: themeModel.theme.textTheme.bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (estimatedAnnualIncome) => setState(
                    () => this.estimatedAnnualIncome = estimatedAnnualIncome!,
                  ),
                  underline: Container(
                    height: 1,
                    width: double.infinity,
                    color: themeModel.secondTextColor,
                  ),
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
