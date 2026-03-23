import 'package:flutter/material.dart';
import 'package:flutter_linkify/flutter_linkify.dart';
import 'package:url_launcher/url_launcher.dart';

class LegalPrivacyScreen extends StatelessWidget {
  static const routeName = "/privacy";
  const LegalPrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy Policy'), centerTitle: true),
      body: const PrivacyContent(),
    );
  }
}

class PrivacyContent extends StatelessWidget {
  const PrivacyContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          SectionTitle('Privacy Policy'),
          SectionSubtitle('Introduction'),
          SectionText(
            'This Privacy Policy explains how Temtum Services (Pty) Ltd (“we”, “us”, “our”), '
            'a fintech company licensed and regulated by the Non-Bank Financial Institutions '
            'Regulatory Authority (NBFIRA) in Botswana, collects, uses, stores, and protects '
            'your personal data when you use https://temtumservices.co.bw and https://tsw.co.bw (the “Token”).',
          ),
          SectionSubtitle('Data We Collect'),
          SectionText(
            'We may collect and process the following personal data:',
          ),
          BulletText('Identity data (e.g., name, date of birth)'),
          BulletText('Contact data (e.g., email address, phone number)'),
          SectionText(
            'Phone number is required for booking confirmations, emergency park communication, '
            'and coordination with licensed tourism operators in Botswana. It is not used for marketing without consent.',
          ),
          BulletText('Financial data (e.g., wallet activity)'),
          BulletText('Technical data (e.g., IP address, browser type)'),
          BulletText('Usage data (e.g., user behaviour on the Website)'),
          SectionSubtitle('How We Use Your Data'),
          SectionText('We use your data to:'),
          BulletText('Provide and manage Website services'),
          BulletText(
            'Comply with regulatory and government statistical obligations (including AML/CFT requirements)',
          ),
          BulletText('Communicate with you and provide customer support'),
          BulletText('Improve the Website and user experience'),
          SectionSubtitle('Data Sharing and Disclosure'),
          SectionText(
            'We do not sell your personal data. We may share it with:',
          ),
          BulletText(
            'Regulatory or law enforcement authorities where legally required',
          ),
          BulletText(
            'Our service providers, under appropriate confidentiality agreements',
          ),
          SectionSubtitle('Your Rights'),
          SectionText('You have the right to:'),
          BulletText('Access and correct your personal data'),
          BulletText(
            'Object to or restrict processing in certain circumstances',
          ),
          BulletText('Withdraw consent where processing is based on consent'),
          SectionText(
            'To exercise your rights, contact info@temtumservices.co.bw',
          ),
          SectionSubtitle('Data Security'),
          SectionText(
            'We implement reasonable technical and organisational measures to protect your data. '
            'However, no system is completely secure, and we cannot guarantee absolute security.',
          ),
          SectionSubtitle('Retention'),
          SectionText(
            'We retain personal data only as long as necessary to fulfill the purposes we collected it for, '
            'including legal, regulatory, or reporting requirements.',
          ),
          SectionSubtitle('Changes to This Policy'),
          SectionText(
            'We may update this Privacy Policy from time to time. Please review it periodically. '
            'Changes take effect once posted on our Website.',
          ),
          SectionSubtitle('Governing Law'),
          SectionText(
            'This Privacy Policy is governed by the laws of the Republic of Botswana.',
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
