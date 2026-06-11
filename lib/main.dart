import 'package:darp_app/core/cache/cache_helper.dart';
import 'package:flutter/material.dart';
import 'test.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DARB App',
      debugShowCheckedModeBanner: false,
      home: Test(),
    );
  }
}
