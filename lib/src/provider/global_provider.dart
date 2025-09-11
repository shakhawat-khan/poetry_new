import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Create a TextEditingController provider family.
/// The family parameter is treated as an identifier or initial text.
/// Use different strings to get different controllers.
final textControllerProvider =
    Provider.autoDispose.family<TextEditingController, String>(
  (ref, initialTextOrId) {
    final controller = TextEditingController();

    // If you want to observe controller changes, you can:
    // final listener = () => ref.state = ...; // not needed for plain controller usage
    // controller.addListener(listener);

    // dispose controller when provider is disposed
    ref.onDispose(() {
      // controller.removeListener(listener); // if you added one
      controller.dispose();
    });

    return controller;
  },
);

final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);
