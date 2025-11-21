import 'package:flutter/material.dart';
import 'package:flutter_linkify/flutter_linkify.dart';
import 'package:url_launcher/url_launcher.dart';

class TermsScreen extends StatelessWidget {
  static const routeName = "/terms";
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Terms of Use'),
        centerTitle: true,
      ),
      body: const TermsContent(),
    );
  }
}

class TermsContent extends StatelessWidget {
  const TermsContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          SectionTitle('Terms of Use'),
          SectionSubtitle('Introduction'),
          SectionText(
            'Welcome to https://www.temtumservices.co.bw and https://tsw.co.bw / (the “Token”).',
          ),
          SectionText(
            'This Website is owned and operated by Temtum Services (Pty) Ltd, a fintech company incorporated in Botswana and licensed and regulated by the Non-Bank Financial Institutions Regulatory Authority (NBFIRA), with company registration number BW6027833 and its registered office located in Gaborone, Botswana.',
          ),
          SectionText(
            'Your use of the Website is subject to these website terms of use (the “Terms”). Please read them carefully before using the Website. If you do not agree to these Terms, you must not use the Website.',
          ),
          SectionText(
            'In these Terms, “we”, “our”, or “us” refers to Temtum Services (Pty) Ltd, and “you” or “your” refers to you as the user of the Website.',
          ),
          SectionText(
            'To contact us, please email info@temtumservices.co.bw',
          ),
          SectionSubtitle('Use of the Website'),
          SectionText(
            'By using the Website, you agree to be bound by these Terms. If you do not agree to accept these Terms, you must not use the Website.',
          ),
          SectionText(
            'We may revise these Terms at any time, and you should check this page regularly. Your continued use of the Website following any changes constitutes acceptance of the updated Terms.',
          ),
          SectionText(
            'Please read our Privacy Notice at https://temtumservices.co.bw/privacy, which explains how we collect and use your personal data.',
          ),
          SectionText(
            'If you purchase any “TSW” tokens or create a wallet through the Website, the Temtum & Wallet Terms available at https://tsw.co.bw/ will govern those activities. In case of any inconsistency between these Terms and the TSW Terms, the TSW Terms will prevail. Please ensure you understand the risks involved before purchasing TSW or creating a wallet.',
          ),
          SectionText(
            'Access to this Website may not be lawful in some jurisdictions. You are solely responsible for complying with local laws and regulations in your jurisdiction.',
          ),
          SectionSubtitle('Accessing Our Website'),
          SectionText(
            'We may suspend, withdraw, or discontinue the Website at any time without notice. We will not be liable if the Website is unavailable for any reason.',
          ),
          SectionText(
            'You are responsible for ensuring that anyone who accesses the Website via your internet connection is aware of these Terms and complies with them.',
          ),
          SectionText(
            'The content on our Website is for general information only and is not financial, investment, or legal advice. You should seek independent advice before making any decisions based on information provided.',
          ),
          SectionText(
            'We strive to keep Website content accurate, but we make no warranties or guarantees regarding its completeness or timeliness.',
          ),
          SectionText(
            'You agree not to:',
          ),
          BulletText(
              'Reverse engineer or interfere with the Website’s operation;'),
          BulletText('Use the Website for unlawful or unauthorised purposes;'),
          BulletText(
              'Use another person’s credentials or personal information;'),
          BulletText('Introduce viruses or malicious code;'),
          BulletText(
              'Copy, distribute, or commercially exploit any content without prior written consent.'),
          SectionText(
            'If provided with a username, password, or keypair, you must treat that information as confidential and not share it with others.',
          ),
          SectionText(
            'You are responsible for all activity conducted through your credentials and must inform us immediately of any unauthorised use or security breach.',
          ),
          SectionSubtitle('Intellectual Property Rights'),
          SectionText(
            'We own or license all intellectual property on the Website, including materials, content, and TSWANA platform technology. These rights are protected by laws in Botswana and international treaties.',
          ),
          SectionText(
            'You must not use or reproduce any part of the Website without our written permission. Contact Us for any reproduction or licensing requests.',
          ),
          SectionText(
            'Any breach of these rights may result in termination of access and possible legal action.',
          ),
          SectionSubtitle('Liability'),
          SectionText(
            'The Website is provided on an “as is” and “as available” basis. We do not guarantee it will meet your requirements, be secure, error-free, or virus-free.',
          ),
          SectionText(
            'We are not responsible for third-party websites linked on our Website. These are provided for informational purposes only, and we are not liable for their content or any loss resulting from their use.',
          ),
          SectionText(
            'To the maximum extent permitted by Botswana law, we exclude all warranties and will not be liable for:',
          ),
          BulletText('Loss of profits, revenue, or data;'),
          BulletText('Business interruption or loss of opportunity;'),
          BulletText('Reputational harm;'),
          BulletText('Indirect or consequential loss.'),
          SectionText(
            'Nothing in these Terms limits or excludes liability where it would be unlawful to do so.',
          ),
          SectionSubtitle('Linking to Our Website'),
          SectionText(
            'We may prohibit linking to our Website at our discretion. Any links must be fair, non-deceptive, and must not imply endorsement or association without written permission.',
          ),
          SectionSubtitle('Governing Law'),
          SectionText(
            'These Terms shall be governed by and construed in accordance with the laws of the Republic of Botswana, and any disputes shall be subject to the exclusive jurisdiction of the courts of Botswana.',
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
