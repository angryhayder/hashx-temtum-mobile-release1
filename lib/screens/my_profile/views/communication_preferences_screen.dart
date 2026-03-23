import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tourist/utils/constants.dart';

/// Keys for persisting communication preferences (Apple compliance).
const String _keyPhoneBookingOperational = 'pref_phone_booking_operational';
const String _keyPromotionalUpdates = 'pref_promotional_updates';

class CommunicationPreferencesScreen extends StatefulWidget {
  static const routeName = "/communication-preferences";

  const CommunicationPreferencesScreen({super.key});

  @override
  State<CommunicationPreferencesScreen> createState() =>
      _CommunicationPreferencesScreenState();
}

class _CommunicationPreferencesScreenState
    extends State<CommunicationPreferencesScreen> {
  bool _usePhoneForBookingOperational = true;
  bool _receivePromotionalUpdates = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _usePhoneForBookingOperational =
          prefs.getBool(_keyPhoneBookingOperational) ?? true;
      _receivePromotionalUpdates =
          prefs.getBool(_keyPromotionalUpdates) ?? false;
      _loading = false;
    });
  }

  Future<void> _setPhoneBookingOperational(bool value) async {
    setState(() => _usePhoneForBookingOperational = value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyPhoneBookingOperational, value);
  }

  Future<void> _setPromotionalUpdates(bool value) async {
    setState(() => _receivePromotionalUpdates = value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyPromotionalUpdates, value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Communication preferences'),
        centerTitle: true,
        backgroundColor: Constants.colorWhite,
        foregroundColor: Constants.colorBlack,
        elevation: 0,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Choose how we use your phone number and send you updates. '
                    'Phone number is required only for bookings and operational communications.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Constants.colorGray,
                          height: 1.4,
                        ),
                  ),
                  const SizedBox(height: 24),
                  _buildSwitchTile(
                    title: 'Use my phone number for booking and operational communications only',
                    subtitle: 'Booking confirmations, park communication, coordination with operators',
                    value: _usePhoneForBookingOperational,
                    onChanged: _setPhoneBookingOperational,
                  ),
                  const SizedBox(height: 16),
                  _buildSwitchTile(
                    title: 'Receive promotional updates',
                    subtitle: 'News, offers and marketing (optional)',
                    value: _receivePromotionalUpdates,
                    onChanged: _setPromotionalUpdates,
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Constants.colorGray4,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Constants.colorBlack,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 13,
                    color: Constants.colorGray,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Constants.colorPrimary,
          ),
        ],
      ),
    );
  }
}
