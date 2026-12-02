import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_navigator.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/theme/app_theme.dart';
import 'package:wa_crm_mobile/core/theme/theme_controller.dart';
import 'package:wa_crm_mobile/features/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: WaCrmApp()));
}

class WaCrmApp extends ConsumerWidget {
  const WaCrmApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeControllerProvider);

    return MaterialApp(
      navigatorKey: appNavigatorKey,
      title: AppBrand.name,
      debugShowCheckedModeBanner: false,
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      themeMode: themeMode,
      home: const SplashScreen(),
    );
  }
}
