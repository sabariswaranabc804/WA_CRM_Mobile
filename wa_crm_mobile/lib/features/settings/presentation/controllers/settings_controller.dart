import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/features/auth/domain/models/auth_model.dart';
import 'package:wa_crm_mobile/features/settings/data/settings_repository.dart';
import 'package:wa_crm_mobile/features/settings/domain/models/app_notification.dart';
import 'package:wa_crm_mobile/features/settings/domain/models/channel_account.dart';

class SettingsState {
  final AuthModelDataUser? user;
  final List<AppNotification> notifications;
  final List<ChannelAccount> channels;
  final bool isLoading;
  final String? errorMessage;

  const SettingsState({
    this.user,
    this.notifications = const [],
    this.channels = const [],
    this.isLoading = true,
    this.errorMessage,
  });

  int get unreadCount => notifications.where((n) => !n.isRead).length;

  SettingsState copyWith({
    AuthModelDataUser? user,
    List<AppNotification>? notifications,
    List<ChannelAccount>? channels,
    bool? isLoading,
    String? errorMessage,
  }) {
    return SettingsState(
      user: user ?? this.user,
      notifications: notifications ?? this.notifications,
      channels: channels ?? this.channels,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

class SettingsNotifier extends Notifier<SettingsState> {
  @override
  SettingsState build() {
    // loadSettings();
    return const SettingsState();
  }

  SettingsRepository get _repo => ref.read(settingsRepositoryProvider);

  Future<void> loadSettings() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final user = await _repo.getMe();
      final notifications = await _repo.getNotifications();
      final channels = await _repo.getChannelAccounts();

      state = state.copyWith(
        user: user,
        notifications: notifications,
        channels: channels,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to load settings: $e',
      );
    }
  }

  Future<void> markAllNotificationsRead() async {
    try {
      await _repo.markAllNotificationsRead();
      final updated = state.notifications.map((n) => n.copyWith(isRead: true)).toList();
      state = state.copyWith(notifications: updated);
    } catch (_) {}
  }

  Future<void> markNotificationRead(int id) async {
    try {
      await _repo.markNotificationRead(id);
      final updated = state.notifications.map((n) {
        return n.id == id ? n.copyWith(isRead: true) : n;
      }).toList();
      state = state.copyWith(notifications: updated);
    } catch (_) {}
  }
}

final settingsControllerProvider =
    NotifierProvider<SettingsNotifier, SettingsState>(
  SettingsNotifier.new,
);
