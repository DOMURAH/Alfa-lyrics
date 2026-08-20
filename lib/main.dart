import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_premium_app/core/theme/app_theme.dart';
import 'package:flutter_premium_app/data/services/notification_service.dart';
import 'package:flutter_premium_app/data/services/settings_service.dart';
import 'package:flutter_premium_app/presentation/providers/router_provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_quill/flutter_quill.dart'
    show FlutterQuillLocalizations;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await SettingsService.initialize();
  await NotificationService.instance.initialize();
  await NotificationService.instance.requestPermissions();

  runApp(
    const ProviderScope(
      child: PremiumApp(),
    ),
  );
}

class PremiumApp extends ConsumerWidget {
  const PremiumApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Premium Flutter App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      routerConfig: router,
      builder: (context, child) {
        return AnimatedTheme(
          duration: const Duration(milliseconds: 400),
          data: AppTheme.darkTheme,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 350),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            child: child,
          ),
        );
      },
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        FlutterQuillLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('fr'),
        Locale('en'),
      ],
    );
  }
}
