import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/segments/presentation/controllers/segments_controller.dart';
import 'package:wa_crm_mobile/features/segments/presentation/controllers/state/create_segment_state.dart';

export 'package:wa_crm_mobile/features/segments/presentation/controllers/state/create_segment_state.dart';

class CreateSegmentController extends Notifier<CreateSegmentState> {
  @override
  CreateSegmentState build() => const CreateSegmentState();

  void setType(String type) {
    state = state.copyWith(type: type, clearError: true);
  }

  void setCombinator(String combinator) {
    state = state.copyWith(combinator: combinator, clearError: true);
  }

  void setRuleField(String ruleField) {
    state = state.copyWith(ruleField: ruleField, clearError: true);
  }

  void setRuleOperator(String ruleOperator) {
    state = state.copyWith(ruleOperator: ruleOperator, clearError: true);
  }

  void toggleTag(String tagName, bool selected) {
    final next = {...state.selectedTagNames};
    if (selected) {
      next.add(tagName);
    } else {
      next.remove(tagName);
    }
    state = state.copyWith(
      selectedTagNames: next,
      combinator: next.length > 1 ? 'OR' : state.combinator,
      clearError: true,
    );
  }

  void toggleContact(String contactId, bool selected) {
    final next = {...state.selectedContactIds};
    if (selected) {
      next.add(contactId);
    } else {
      next.remove(contactId);
    }
    state = state.copyWith(selectedContactIds: next, clearError: true);
  }

  Future<bool> submit({
    required String name,
    required String description,
    required String ruleValue,
  }) async {
    if (state.isSubmitting) return false;

    if (state.type == 'static' && state.selectedContactIds.isEmpty) {
      state = state.copyWith(
        errorMessage: 'Select at least 1 contact for a static list',
      );
      return false;
    }

    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final segmentsCtrl = ref.read(segmentsControllerProvider.notifier);
      final trimmedDesc = description.trim();

      if (state.type == 'dynamic') {
        final conditions = <Map<String, dynamic>>[];

        if (state.ruleField == 'tag') {
          if (state.ruleOperator == 'exists') {
            conditions.add({
              'field': 'tag',
              'operator': 'exists',
              'value': '',
            });
          } else if (state.selectedTagNames.isNotEmpty) {
            for (final tagName in state.selectedTagNames) {
              conditions.add({
                'field': 'tag',
                'operator': state.ruleOperator,
                'value': tagName,
              });
            }
          }
        } else {
          final val = ruleValue.trim();
          if (state.ruleOperator == 'exists' || val.isNotEmpty) {
            conditions.add({
              'field': state.ruleField,
              'operator': state.ruleOperator,
              'value': state.ruleOperator == 'exists' ? '' : val,
            });
          }
        }

        if (conditions.isEmpty) {
          state = state.copyWith(
            isSubmitting: false,
            errorMessage: 'Add at least one condition value',
          );
          return false;
        }

        await segmentsCtrl.createSegment(
          name: name.trim(),
          type: 'dynamic',
          description: trimmedDesc.isEmpty ? null : trimmedDesc,
          filterRules: {
            'operator': state.combinator,
            'conditions': conditions,
          },
        );
      } else {
        final ids = state.selectedContactIds
            .map((id) => int.tryParse(id) ?? id)
            .toList();
        await segmentsCtrl.createSegment(
          name: name.trim(),
          type: 'static',
          description: trimmedDesc.isEmpty ? null : trimmedDesc,
          contactIds: ids,
        );
      }

      state = state.copyWith(isSubmitting: false);
      return true;
    } catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: e is ApiException ? e.message : 'Failed to create segment: $e',
      );
      return false;
    }
  }
}

final createSegmentControllerProvider =
    NotifierProvider.autoDispose<CreateSegmentController, CreateSegmentState>(
  CreateSegmentController.new,
);
