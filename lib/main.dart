import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:package_info_plus/package_info_plus.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final packageInfo = await PackageInfo.fromPlatform();
  final text = '${Platform.operatingSystem}: version=${packageInfo.version} buildNumber=${packageInfo.buildNumber}';
  print(text);

  runApp(Center(child: Text(text, textDirection: TextDirection.ltr)));
}
