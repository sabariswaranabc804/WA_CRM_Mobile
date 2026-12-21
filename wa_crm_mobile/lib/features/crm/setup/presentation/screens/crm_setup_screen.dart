import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class CrmSettingsData {
  final List<String> leadSources;
  final List<String> lostReasons;
  final List<String> unqualifiedReasons;
  final List<String> documentCategories;
  final String? chatbotRouting;
  final String? adsRouting;

  const CrmSettingsData({
    this.leadSources = const [],
    this.lostReasons = const [],
    this.unqualifiedReasons = const [],
    this.documentCategories = const [],
    this.chatbotRouting,
    this.adsRouting,
  });

  factory CrmSettingsData.fromJson(Map<String, dynamic> json) {
    List<String> strList(String key) {
      final raw = json[key];
      if (raw is! List) return const [];
      return raw
          .map((e) => e is Map ? (e['label'] ?? e['name'] ?? e['value']) : e)
          .where((e) => e != null && '$e'.trim().isNotEmpty)
          .map((e) => '$e'.trim())
          .toList();
    }

    final routing = json['enquiry_routing'] is Map
        ? Map<String, dynamic>.from(json['enquiry_routing'] as Map)
        : const <String, dynamic>{};

    return CrmSettingsData(
      leadSources: strList('lead_sources'),
      lostReasons: strList('lost_reasons'),
      unqualifiedReasons: strList('unqualified_reasons'),
      documentCategories: strList('document_categories'),
      chatbotRouting: routing['chatbot']?.toString(),
      adsRouting: routing['ads']?.toString(),
    );
  }
}

final crmSetupRepositoryProvider = Provider<CrmSetupRepository>((ref) {
  return CrmSetupRepository(apiClient: ref.watch(apiClientProvider));
});

class CrmSetupRepository {
  final ApiClient apiClient;
  CrmSetupRepository({required this.apiClient});

  Future<CrmSettingsData> getSettings() async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.crmSettings,
    );
    final raw = response is Map
        ? Map<String, dynamic>.from(response)
        : <String, dynamic>{};
    final data = raw['data'] is Map
        ? Map<String, dynamic>.from(raw['data'] as Map)
        : raw;
    return CrmSettingsData.fromJson(data);
  }
}

class CrmSetupState {
  final CrmSettingsData? settings;
  final bool isLoading;
  final String? errorMessage;

  const CrmSetupState({
    this.settings,
    this.isLoading = true,
    this.errorMessage,
  });

  CrmSetupState copyWith({
    CrmSettingsData? settings,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CrmSetupState(
      settings: settings ?? this.settings,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class CrmSetupController extends Notifier<CrmSetupState> {
  @override
  CrmSetupState build() {
    Future.microtask(() => load());
    return const CrmSetupState(isLoading: true);
  }

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final settings = await ref.read(crmSetupRepositoryProvider).getSettings();
      if (!ref.mounted) return;
      state = state.copyWith(
        settings: settings,
        isLoading: false,
        clearError: true,
      );
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage: apiErrorMessage(e),
      );
    }
  }
}

final crmSetupControllerProvider =
    NotifierProvider.autoDispose<CrmSetupController, CrmSetupState>(
  CrmSetupController.new,
);

class CrmSetupScreen extends ConsumerWidget {
  const CrmSetupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(crmSetupControllerProvider);
    final controller = ref.read(crmSetupControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('CRM Setup')),
      body: RefreshIndicator(
        onRefresh: controller.load,
        child: state.isLoading && state.settings == null
            ? const AppLoader()
            : state.errorMessage != null && state.settings == null
                ? AppErrorState(
                    message: state.errorMessage!,
                    onRetry: controller.load,
                  )
                : _buildContent(state.settings),
      ),
    );
  }

  Widget _buildContent(CrmSettingsData? s) {
    if (s == null) {
      return const AppEmptyState(
        icon: Icons.tune_rounded,
        title: 'No CRM setup data',
      );
    }
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        AppCard(
          margin: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Enquiry Routing',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: AppSpacing.sm),
              AppInfoRow('Chatbot', (s.chatbotRouting ?? 'leads').toUpperCase()),
              AppInfoRow('Ads (CTWA)', (s.adsRouting ?? 'leads').toUpperCase()),
            ],
          ),
        ),
        if (s.leadSources.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          _ChipCard(title: 'Lead Sources', items: s.leadSources),
        ],
        if (s.lostReasons.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          _ChipCard(title: 'Lost Reasons', items: s.lostReasons),
        ],
        if (s.unqualifiedReasons.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          _ChipCard(title: 'Unqualified Reasons', items: s.unqualifiedReasons),
        ],
        if (s.documentCategories.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          _ChipCard(title: 'Document Types', items: s.documentCategories),
        ],
      ],
    );
  }
}

class _ChipCard extends StatelessWidget {
  final String title;
  final List<String> items;

  const _ChipCard({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: items.map((e) => AppBadge(label: e)).toList(),
          ),
        ],
      ),
    );
  }
}
