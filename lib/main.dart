import 'package:darp_app/core/cache/cache_helper.dart';
import 'package:darp_app/core/localization/localization_claude.dart';
import 'package:darp_app/core/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/routes/app_router.dart';

final ValueNotifier<Locale> appLocale = ValueNotifier(const Locale('ar'));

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
    return ValueListenableBuilder<Locale>(
      valueListenable: appLocale,
      builder: (context, locale, _) {
        return MaterialApp.router(
          title: 'DARB App',
          debugShowCheckedModeBanner: false,
          theme: ThemeManger.lightTheme(),
          darkTheme: ThemeManger.darkTheme(),
          themeMode: ThemeMode.system,
          routerConfig: router,
          locale: locale,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('ar'),
            Locale('en'),
          ],
        );
      },
    );
  }
}
