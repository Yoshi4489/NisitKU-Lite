import 'package:flutter/material.dart';

class YesNoDialog {
  // Static method to show the dialog
  // Using static allows you to call it without creating an instance: YesNoDialog.show(...)
  static Future<void> show(
      BuildContext context, { // BuildContext is needed to display the dialog in the widget tree
        required String title, // The title text displayed at the top of the dialog
        required String description, // The main message/content of the dialog
        VoidCallback? onYes, // Optional function to execute if user presses "Yes"
        VoidCallback? onNo,  // Optional function to execute if user presses "No"
      }) {
    return showDialog(
      context: context,
      // User cannot dismiss by tapping outside; must press a button
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: Text(description),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
                if (onNo != null) onNo(); // Call the onNo function if provided
              },
              child: const Text("No"), // Button label
            ),
            // "Yes" button
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                if (onYes != null) onYes();
              },
              child: const Text("Yes"),
            ),
          ],
        );
      },
    );
  }
}
