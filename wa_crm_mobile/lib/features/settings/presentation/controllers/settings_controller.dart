import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/core/network/realtime_service.dart';
import 'package:wa_crm_mobile/features/auth/domain/models/auth_model.dart';
import 'package:wa_crm_mobile/features/auth/presentation/controllers/auth_controller.dart';
import 'package:wa_crm_mobile/features/settings/data/settings_repository.dart';
import 'package:wa_crm_mobile/features/settings/domain/models/app_notification.dart';
import 'package:wa_crm_mobile/features/settings/domain/models/channel_account.dart';

class SettingsState {
  final AuthModelDataUser? user;
  final AuthModelDataTenant? tenant;
  final List<AppNotification> notifications;
  final List<ChannelAccount> channels;
  final bool isLoading;
  final String? errorMessage;

  const SettingsState({
    this.user,
    this.tenant,
    this.notifications = const [],
    this.channels = const [],
    this.isLoading = false,
    this.errorMessage,
  });

  int get unreadCount => notifications.where((n) => !n.isRead).length;

  SettingsState copyWith({
    AuthModelDataUser? user,
    AuthModelDataTenant? tenant,
    List<AppNotification>? notifications,
    List<ChannelAccount>? channels,
    bool? isLoading,
    String? errorMessage,
  }) {
    return SettingsState(
      user: user ?? this.user,
      tenant: tenant ?? this.tenant,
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
    ref.listen<AsyncValue<RealtimeEvent>>(realtimeEventsProvider, (_, next) {
      final ev = next.asData?.value;
      if (ev == null) return;
      if (ev.event == 'notification.created' ||
          ev.event == 'realtime.reconnected') {
        silentRefresh();
      }
    });

    final authData = ref.read(authControllerProvider).authModel?.data;
    Future.microtask(() => loadSettings());

    return SettingsState(
      user: authData?.user,
      tenant: authData?.tenant,
      isLoading: authData == null,
    );
  }

  SettingsRepository get _repo => ref.read(settingsRepositoryProvider);

  Future<void> loadSettings() async {
    state = state.copyWith(isLoading: state.user == null, errorMessage: null);
    try {
      final results = await Future.wait([
        _repo.getWorkspaceProfile(),
        _repo.getNotifications(),
        _repo.getChannelAccounts(),
      ]);
      if (!ref.mounted) return;

      final profile = results[0] as WorkspaceProfile;
      final notifications = results[1] as List<AppNotification>;
      final channels = results[2] as List<ChannelAccount>;

      state = state.copyWith(
        user: profile.user,
        tenant: profile.tenant ?? state.tenant,
        notifications: notifications,
        channels: channels,
        isLoading: false,
        errorMessage: null,
      );
    } catch (e) {
      if (!ref.mounted) return;
      final msg =
          e is ApiException ? e.message : 'Failed to load workspace profile';
      state = state.copyWith(isLoading: false, errorMessage: msg);
    }
  }

  Future<void> silentRefresh() async {
    try {
      final results = await Future.wait([
        _repo.getNotifications(),
        _repo.getChannelAccounts(),
      ]);
      if (!ref.mounted) return;
      state = state.copyWith(
        notifications: results[0] as List<AppNotification>,
        channels: results[1] as List<ChannelAccount>,
      );
    } catch (_) {}
  }

  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) {
    return _repo.changePassword(
      oldPassword: oldPassword,
      newPassword: newPassword,
    );
  }

  Future<void> deleteAccount({
    required String confirmSlug,
    String? password,
  }) {
    return _repo.deleteAccount(
      confirmSlug: confirmSlug,
      password: password,
    );
  }

  Future<void> markAllNotificationsRead() async {
    try {
      await _repo.markAllNotificationsRead();
      final updated =
          state.notifications.map((n) => n.copyWith(isRead: true)).toList();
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
