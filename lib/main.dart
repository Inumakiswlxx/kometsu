import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:device_preview/device_preview.dart';

import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool seen = prefs.getBool("seenWelcome") ?? false;

  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) => MyApp(seen: seen),
    ),
  );
}







