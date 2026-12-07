import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';

part 'templates_controller_state.freezed.dart';

@freezed
abstract class TemplatesControllerState with _$TemplatesControllerState {
  const TemplatesControllerState._();

  const factory TemplatesControllerState({
    @Default([]) List<MessageTemplate> templates,
    @Default(false) bool isLoading,
    @Default(false) bool isSyncing,
    @Default('whatsapp') String selectedChannel,
    @Default('all') String selectedCategory,
    @Default('all') String selectedStatus,
    @Default('') String searchQuery,
    String? syncBanner,
    String? errorMessage,
  }) = _TemplatesControllerState;

  List<MessageTemplate> get filteredTemplates {
    final q = searchQuery.trim().toLowerCase();
    if (q.isEmpty) return templates;
    return templates
        .where(
          (t) =>
              t.name.toLowerCase().contains(q) ||
              t.bodyText.toLowerCase().contains(q) ||
              t.headerText.toLowerCase().contains(q),
        )
        .toList();
  }
}
