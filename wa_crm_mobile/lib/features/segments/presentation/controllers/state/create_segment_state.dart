class CreateSegmentState {
  final String type; // 'dynamic' or 'static'
  final String combinator; // 'AND' or 'OR'
  final String ruleField; // 'tag', 'full_name', 'email', 'phone', 'attributes.city'
  final String ruleOperator; // 'equals', 'not_equals', 'contains', 'exists'
  final Set<String> selectedTagNames;
  final Set<String> selectedContactIds;
  final bool isSubmitting;
  final String? errorMessage;

  const CreateSegmentState({
    this.type = 'dynamic',
    this.combinator = 'AND',
    this.ruleField = 'tag',
    this.ruleOperator = 'equals',
    this.selectedTagNames = const {},
    this.selectedContactIds = const {},
    this.isSubmitting = false,
    this.errorMessage,
  });

  CreateSegmentState copyWith({
    String? type,
    String? combinator,
    String? ruleField,
    String? ruleOperator,
    Set<String>? selectedTagNames,
    Set<String>? selectedContactIds,
    bool? isSubmitting,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CreateSegmentState(
      type: type ?? this.type,
      combinator: combinator ?? this.combinator,
      ruleField: ruleField ?? this.ruleField,
      ruleOperator: ruleOperator ?? this.ruleOperator,
      selectedTagNames: selectedTagNames ?? this.selectedTagNames,
      selectedContactIds: selectedContactIds ?? this.selectedContactIds,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
