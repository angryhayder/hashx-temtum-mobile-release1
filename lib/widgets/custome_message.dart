import 'package:flutter/material.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:upgrader/upgrader.dart';
// Custom messages for the forced update dialog

class CustomMessages extends UpgraderMessages {
  @override
  String get title => 'UPDATE';

  // @override
  // String get body =>
  //     'A new version of Temtum Tswana is available. Please update to continue using the app.';

  @override
  String get prompt => 'Would you like to update it now?';

  @override
  String get releaseNotes =>
      'What\'s new: Security updates and performance improvements.';

  @override
  String get buttonTitleUpdate => 'Update Now';
}

class MyForcedUpdateAlert extends UpgradeAlert {
  MyForcedUpdateAlert({super.key, super.upgrader, super.child});

  @override
  UpgradeAlertState createState() => MyForcedUpdateAlertState();
}

class MyForcedUpdateAlertState extends UpgradeAlertState {
  @override
  void showTheDialog({
    required BuildContext context,
    required String? title,
    required String message,
    required String? releaseNotes,
    required bool barrierDismissible,
    required UpgraderMessages messages,
    Key? key,
  }) {
    // We save that we are showing the alert
    widget.upgrader.saveLastAlerted();

    showDialog(
      context: context,
      barrierDismissible: false, // Force the user to stay
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title ?? 'Update Available'),
          content: Text(message),
          actions: [
            // YOUR CUSTOM BUTTON HERE
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: ThemeModel().accentColor, // Custom color
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () =>
                  onUserUpdated(context, false), // Logic to go to store
              child: Text(
                messages.buttonTitleUpdate,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }
}
