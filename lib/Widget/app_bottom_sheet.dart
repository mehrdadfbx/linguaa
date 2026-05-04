import 'package:flutter/material.dart';

class AppBottomSheet {
  static void show({
    required BuildContext context,
    required Widget child,
    bool isDismissible = false,
  }) {
    showModalBottomSheet(
      context: context,
      isDismissible: isDismissible,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (_) => child,
    );
  }
}
