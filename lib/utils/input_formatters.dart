import 'package:flutter/services.dart';

class PlusSignInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // 1. Remove everything that is not a digit
    String digitsOnly = newValue.text.replaceAll(RegExp(r'\D'), '');

    // 2. If the field is empty, just return an empty value
    if (digitsOnly.isEmpty) {
      return const TextEditingValue(
        text: '',
        selection: TextSelection.collapsed(offset: 0),
      );
    }

    // 3. Add the "+" sign at the start
    String formatted = '+$digitsOnly';

    // 4. Return the new value with the cursor at the end
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}


class EmailInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // 1. Convert to lowercase and remove all whitespace
    String sanitized = newValue.text.toLowerCase().replaceAll(RegExp(r'\s+'), '');

    // 2. Prevent multiple '@' signs
    if (sanitized.split('@').length > 2) {
      return oldValue; // Reject the change if it adds a second @
    }

    // 3. Allow only valid email characters (Letters, numbers, and common symbols)
    // This regex filters out symbols like #, $, %, etc., that aren't usually in emails
    final RegExp emailCharRegex = RegExp(r'[a-z0-9@._\-\+]');
    String filtered = sanitized.split('').where((char) => emailCharRegex.hasMatch(char)).join('');

    return TextEditingValue(
      text: filtered,
      selection: TextSelection.collapsed(offset: filtered.length),
    );
  }
}