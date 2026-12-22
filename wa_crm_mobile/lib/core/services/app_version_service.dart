import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:upgrader/upgrader.dart';
import 'package:url_launcher/url_launcher.dart';

/// Cached live app version & build number from `pubspec.yaml`.
final packageInfoProvider = FutureProvider<PackageInfo>((ref) async {
  return PackageInfo.fromPlatform();
});

class AppUpdateInfo {
  final String currentVersion;
  final String storeVersion;
  final String? releaseNotes;
  final String? storeUrl;
  final bool isForceUpdate;

  const AppUpdateInfo({
    required this.currentVersion,
    required this.storeVersion,
    this.releaseNotes,
    this.storeUrl,
    this.isForceUpdate = false,
  });
}

class AppVersionService {
  AppVersionService._();

  static const String androidPackageId = 'com.akilamtechnologynexus.wacrm';
  static const String iosAppStoreId = '6848962819';
  static bool autoCheckEnabled = true;

  /// Default fallback store URLs when `upgrader` does not supply one.
  static String get fallbackStoreUrl {
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      return 'https://apps.apple.com/app/id$iosAppStoreId';
    }
    return 'https://play.google.com/store/apps/details?id=$androidPackageId';
  }

  /// Checks Google Play / Apple App Store for a newer published version.
  /// Returns `null` if already up to date, offline, or on Web.
  static Future<AppUpdateInfo?> checkForUpdate({String? minAppVersion}) async {
    if (kIsWeb || !autoCheckEnabled) return null;
    try {
      final upgrader = Upgrader(
        minAppVersion: minAppVersion,
        durationUntilAlertAgain: Duration.zero,
      );
      await upgrader.initialize();

      if (!upgrader.isUpdateAvailable()) return null;

      final current = upgrader.currentInstalledVersion ?? '';
      final store = upgrader.currentAppStoreVersion ?? '';
      if (store.isEmpty) return null;

      return AppUpdateInfo(
        currentVersion: current,
        storeVersion: store,
        releaseNotes: upgrader.releaseNotes,
        storeUrl: upgrader.currentAppStoreListingURL ?? fallbackStoreUrl,
        isForceUpdate: upgrader.belowMinAppVersion(),
      );
    } catch (_) {
      return null;
    }
  }

  /// Opens the Play Store / App Store listing for this app.
  static Future<bool> openStore(String? storeUrl) async {
    final target = (storeUrl != null && storeUrl.trim().isNotEmpty)
        ? storeUrl.trim()
        : fallbackStoreUrl;
    final uri = Uri.tryParse(target);
    if (uri == null) return false;
    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
