import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/deals/data/crm_deals_repository.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/data/crm_leads_repository.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';
import 'package:wa_crm_mobile/features/crm/setup/data/crm_setup_repository.dart';
import 'package:wa_crm_mobile/features/crm/setup/domain/models/crm_setup_model.dart';
import 'package:wa_crm_mobile/features/crm/setup/presentation/controllers/state/crm_setup_controller_state.dart';

export 'package:wa_crm_mobile/features/crm/setup/presentation/controllers/state/crm_setup_controller_state.dart';

part 'crm_setup_controller.g.dart';

@riverpod
class CrmSetupController extends _$CrmSetupController {
  CrmSetupRepository get _repo => ref.read(crmSetupRepositoryProvider);

  @override
  CrmSetupControllerState build() {
    Future.microtask(() => load());
    return CrmSetupControllerState.initial();
  }

  Future<void> load() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final results = await Future.wait([
        _repo.getSettings(),
        _repo.getRules().catchError((_) => <CrmAssignmentRule>[]),
        _repo.getTeams().catchError((_) => <CrmTeamItem>[]),
        ref
            .read(crmLeadsRepositoryProvider)
            .getOwners()
            .catchError((_) => <CrmLeadOwnerOption>[]),
        ref
            .read(crmDealsRepositoryProvider)
            .getPipelines()
            .catchError((_) => <CrmPipeline>[]),
      ]);
      if (!ref.mounted) return;
      final settings = results[0] as CrmSettingsData;
      state = state.copyWith(
        settings: settings,
        rules: results[1] as List<CrmAssignmentRule>,
        teams: results[2] as List<CrmTeamItem>,
        owners: results[3] as List<CrmLeadOwnerOption>,
        pipelines: results[4] as List<CrmPipeline>,
        chatbotRouting: settings.chatbotRouting ?? 'lead',
        adsRouting: settings.adsRouting ?? 'lead',
        routingDirty: false,
        isLoading: false,
        errorMessage: null,
      );
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage: apiErrorMessage(e),
      );
    }
  }

  void setChatbotRouting(String value) {
    state = state.copyWith(chatbotRouting: value, routingDirty: true);
  }

  void setAdsRouting(String value) {
    state = state.copyWith(adsRouting: value, routingDirty: true);
  }

  void discardRouting() {
    final s = state.settings;
    state = state.copyWith(
      chatbotRouting: s?.chatbotRouting ?? 'lead',
      adsRouting: s?.adsRouting ?? 'lead',
      routingDirty: false,
    );
  }

  Future<void> saveSettingsSection(Map<String, dynamic> payload) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.saveSettings(payload);
      await load();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> saveRouting() => saveSettingsSection({
        'enquiry_routing': {
          'chatbot': state.chatbotRouting,
          'ads': state.adsRouting,
        },
      });

  Future<void> saveLeadSources(List<CrmLookupItem> items) =>
      saveSettingsSection({
        'lead_sources': items.map((e) => e.toJson()).toList(),
      });

  Future<void> saveLeadStatusLabels(Map<String, String> labels) =>
      saveSettingsSection({'lead_status_labels': labels});

  Future<void> saveReasons({
    required List<String> lostReasons,
    required List<String> unqualifiedReasons,
  }) =>
      saveSettingsSection({
        'lost_reasons': lostReasons,
        'unqualified_reasons': unqualifiedReasons,
      });

  Future<void> saveDocumentCategories(List<CrmLookupItem> items) =>
      saveSettingsSection({
        'document_categories': items.map((e) => e.toJson()).toList(),
      });

  Future<void> createRule(Map<String, dynamic> payload) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.createRule(payload);
      await load();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> updateRule(String id, Map<String, dynamic> payload) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.updateRule(id, payload);
      await load();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> toggleRule(CrmAssignmentRule rule) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.toggleRule(rule.id, !rule.isActive);
      await load();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> deleteRule(String id) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.deleteRule(id);
      await load();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> createTeam({
    required String name,
    int? managerUserId,
    required List<String> memberIds,
  }) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.createTeam(
        name: name,
        managerUserId: managerUserId,
        memberIds: memberIds,
      );
      await load();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> updateTeam(
    String id, {
    required String name,
    int? managerUserId,
    required List<String> memberIds,
  }) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.updateTeam(
        id,
        name: name,
        managerUserId: managerUserId,
        memberIds: memberIds,
      );
      await load();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> deleteTeam(String id) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.deleteTeam(id);
      await load();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }
}
