import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/auth/presentation/controllers/auth_controller.dart';
import 'package:wa_crm_mobile/features/auth/presentation/screens/login_screen.dart';
import 'package:wa_crm_mobile/features/home/presentation/screens/home_shell.dart';
import 'package:wa_crm_mobile/shared/widgets/app_logo.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _bootstrapApp();
  }

  Future<void> _bootstrapApp() async {
    final minDelay = Future<void>.delayed(const Duration(milliseconds: 1000));
    final statusFuture =
        ref.read(authControllerProvider.notifier).restoreSession();

    await minDelay;
    SessionRestoreStatus status;
    try {
      status = await statusFuture;
    } catch (_) {
      status = SessionRestoreStatus.unauthenticated;
    }

    if (!mounted) return;

    switch (status) {
      case SessionRestoreStatus.authenticated:
      case SessionRestoreStatus.offlineWithToken:
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const HomeShell()),
        );
      case SessionRestoreStatus.expired:
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (_) => const LoginScreen(sessionExpired: true),
          ),
        );
      case SessionRestoreStatus.unauthenticated:
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background(context),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const AppLogo(height: 52),
            const SizedBox(height: AppSpacing.xxl),
            SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppColors.accent(context),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),
            Text(
              AppBrand.tagline,
              style: TextStyle(
                fontSize: 12,
                color: AppColors.subtitle(context).withValues(alpha: 0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
