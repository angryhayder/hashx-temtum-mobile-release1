import 'package:flutter/material.dart';
import 'package:flutter_linkify/flutter_linkify.dart';
import 'package:url_launcher/url_launcher.dart';

class LegalWalletTermsScreen extends StatelessWidget {
  static const routeName = "/wallet-terms";
  const LegalWalletTermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Wallet Terms & Conditions'),
        centerTitle: true,
      ),
      body: const WalletTermsContent(),
    );
  }
}

class WalletTermsContent extends StatelessWidget {
  const WalletTermsContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          SectionTitle('Temtum Tswana Wallet Terms and Conditions'),
          SectionSubtitle('Introduction'),
          SectionText(
            'These Wallet Terms and Conditions (“Terms”) govern your use of the cryptocurrency wallet (“Wallet”) '
            'available at https://wallet.temtum.com/, operated by Temtum Tswana Services (Pty) Ltd (“TemtumServices”, '
            '“we”, “us” or “our”), a fintech company incorporated in Botswana and licensed and regulated by the '
            'Non-Bank Financial Institutions Regulatory Authority (NBFIRA).',
          ),
          SectionSubtitle('Eligibility'),
          SectionText(
            'By using the Wallet, you confirm that you are at least 18 years of age, legally capable of entering '
            'into binding agreements, and are not in violation of any applicable laws by accessing or using the Wallet.',
          ),
          SectionSubtitle('Non-Custodial Nature'),
          SectionText(
            'The TSW Wallet is a non-custodial solution. This means that Temtum Tswana Services does not hold your private keys, '
            'and you retain full control and responsibility over your wallet credentials, funds, and any transactions '
            'initiated through the Wallet.',
          ),
          SectionSubtitle('Use of the Wallet'),
          SectionText(
            'You may use the Wallet to store, receive, and transfer TSW tokens to purchase on the Tswana platform. '
            'It is your responsibility to ensure that your use complies with all applicable laws, including local '
            'regulations relating to cryptocurrencies, anti-money laundering (AML), and counter-financing of terrorism (CFT).',
          ),
          SectionSubtitle('Security'),
          SectionText(
            'You must keep your private key, recovery phrase, and any security credentials confidential. '
            'Temtum Tswana will never ask you for your private keys. If you suspect that your credentials have been compromised, '
            'you should discontinue use and take immediate action to protect your funds.',
          ),
          SectionSubtitle('Risks'),
          SectionText(
            'Using the Wallet and interacting with cryptocurrencies involves risks, including:',
          ),
          BulletText('Irreversible transactions;'),
          BulletText('Technological failures or security breaches;'),
          BulletText('Potential regulatory changes.'),
          SectionText(
            'By using the Wallet, you acknowledge and accept these risks.',
          ),
          SectionSubtitle('Prohibited Use'),
          SectionText(
            'You must not use the Wallet for unlawful purposes, including fraud, money laundering, terrorist financing, '
            'or any other activities prohibited under applicable laws and regulations in Botswana or elsewhere.',
          ),
          SectionSubtitle('Fees'),
          SectionText(
            'Temtum Tswana Services may charge transaction or network-related fees. All applicable fees will be disclosed at '
            'the time of transaction and are subject to change based on network conditions or regulatory requirements.',
          ),
          SectionSubtitle('Termination and Suspension'),
          SectionText(
            'Temtum Tswana may suspend or terminate your access to the Wallet at its sole discretion if:',
          ),
          BulletText('You breach these Terms;'),
          BulletText('Required by law or regulatory authority;'),
          BulletText(
              'Suspected fraudulent or suspicious activity is detected.'),
          SectionSubtitle('Limitation of Liability'),
          SectionText(
            'To the fullest extent permitted by law, Temtum Tswana Services is not liable for any losses, including but not limited to:',
          ),
          BulletText('Loss of access due to loss of private keys;'),
          BulletText('Transaction errors or delays;'),
          BulletText('Network or blockchain malfunctions;'),
          BulletText('Indirect or consequential losses.'),
          SectionSubtitle('Data Privacy'),
          SectionText(
            'Please refer to our Privacy Policy at https://temtumservices.co.bw/privacy for information on how we collect, '
            'use, and protect your personal data.',
          ),
          SectionSubtitle('Amendments'),
          SectionText(
            'We reserve the right to update or modify these Terms at any time. Continued use of the Wallet after changes '
            'constitutes acceptance of the revised Terms.',
          ),
          SectionSubtitle('Governing Law'),
          SectionText(
            'These Terms shall be governed by and construed in accordance with the laws of the Republic of Botswana. '
            'Any disputes arising from or related to these Terms shall be subject to the exclusive jurisdiction of the '
            'courts of Botswana.',
          ),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        text,
        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
      ),
    );
  }
}

class SectionSubtitle extends StatelessWidget {
  final String text;
  const SectionSubtitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20.0, bottom: 8.0),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: const Color.fromARGB(255, 64, 166, 218),
            ),
      ),
    );
  }
}

class SectionText extends StatelessWidget {
  final String text;
  const SectionText(this.text, {super.key});

  Future<void> _onOpen(LinkableElement link) async {
    final uri = Uri.parse(link.url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Linkify(
        onOpen: _onOpen,
        text: text,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.4),
        linkStyle: const TextStyle(
          color: Color.fromARGB(255, 64, 166, 218),
          decoration: TextDecoration.underline,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class BulletText extends StatelessWidget {
  final String text;
  const BulletText(this.text, {super.key});

  Future<void> _onOpen(LinkableElement link) async {
    final uri = Uri.parse(link.url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, bottom: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontSize: 16)),
          Expanded(
            child: Linkify(
              onOpen: _onOpen,
              text: text,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(height: 1.4),
              linkStyle: const TextStyle(
                color: Color.fromARGB(255, 64, 166, 218),
                decoration: TextDecoration.underline,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
