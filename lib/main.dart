import 'package:darp_app/core/cache/cache_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/routes/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper().init();
  await dotenv.load(fileName: ".env");
  await Supabase.initialize(
    url: dotenv.env['Supabase_URL']!,
    anonKey: dotenv.env['Supabase_anonKey']!,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'DARB App',
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }
}
