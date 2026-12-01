import 'dart:convert';
import 'dart:developer' as developer;
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template_params.dart';

part 'templates_repository.g.dart';

@riverpod
TemplatesRepository templatesRepository(Ref ref) {
  final client = ref.watch(apiClientProvider);
  return TemplatesRepository(apiClient: client);
}

class TemplatesRepository {
  final ApiClient apiClient;

  TemplatesRepository({required this.apiClient});

  Future<List<MessageTemplate>> listTemplates({
    String? channel,
    String? category,
    String? status,
    String? search,
  }) async {
    final normChannel = _nonAll(channel);
    final normCategory = _nonAll(category);
    final normStatus = _nonAll(status);
    final normSearch =
        (search != null && search.trim().isNotEmpty) ? search.trim() : null;

    final query = <String, dynamic>{
      'channel': ?normChannel,
      'category': ?normCategory,
      'status': ?normStatus,
      'search': ?normSearch,
    };

    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.templates,
      queryParameters: query,
    );

    final rawList = _extractList(response, keys: ['templates', 'items']);
    return _parseList(rawList, MessageTemplate.fromJson, 'template');
  }

  Future<MessageTemplate> getTemplate(int id) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.template(id),
    );
    return MessageTemplate.fromJson(_extractDataMap(response));
  }

  Future<MessageTemplate> createTemplate(TemplateUpsertParams params) async {
    final response = await apiClient.postApiConnection(
      url: ApiEndpoints.templates,
      params: params.toCreatePayload(),
    );
    return MessageTemplate.fromJson(_extractDataMap(response));
  }

  Future<MessageTemplate> updateTemplate(
    int id,
    TemplateUpsertParams params,
  ) async {
    final response = await apiClient.patchApiConnection(
      url: ApiEndpoints.template(id),
      params: params.toUpdatePayload(),
    );
    return MessageTemplate.fromJson(_extractDataMap(response));
  }

  Future<void> deleteTemplate(int id) async {
    await apiClient.deleteApiConnection(url: ApiEndpoints.template(id));
  }

  Future<void> submitTemplate(int id) async {
    await apiClient.postApiConnection(
      url: ApiEndpoints.templateSubmit(id),
      params: const <String, dynamic>{},
    );
  }

  Future<void> checkTemplateStatus(int id) async {
    await apiClient.getApiConnection(url: ApiEndpoints.templateStatus(id));
  }

  Future<MessageTemplate?> duplicateTemplate(int id) async {
    final response = await apiClient.postApiConnection(
      url: ApiEndpoints.templateDuplicate(id),
      params: const <String, dynamic>{},
    );
    final map = _extractDataMap(response);
    if (map.isEmpty || !map.containsKey('id')) return null;
    return MessageTemplate.fromJson(map);
  }

  Future<TemplateSyncResult> syncTemplates() async {
    final response = await apiClient.postApiConnection(
      url: ApiEndpoints.syncTemplates,
      params: const <String, dynamic>{},
    );
    return TemplateSyncResult.fromJson(_extractDataMap(response));
  }

  Future<TemplateMediaUploadResult> uploadHeaderMedia({
    required String headerType,
    required String fileName,
    String? filePath,
    List<int>? bytes,
  }) async {
    final MultipartFile multipart;
    if (bytes != null) {
      multipart = MultipartFile.fromBytes(bytes, filename: fileName);
    } else if (filePath != null && filePath.isNotEmpty) {
      multipart = await MultipartFile.fromFile(filePath, filename: fileName);
    } else {
      throw ArgumentError('Either bytes or filePath must be provided');
    }

    final formData = FormData.fromMap({
      'header_type': headerType.toUpperCase(),
      'file': multipart,
    });

    final response = await apiClient.postMultipartApiConnection(
      url: ApiEndpoints.templateHeaderMedia,
      formData: formData,
    );
    return TemplateMediaUploadResult.fromJson(_extractDataMap(response));
  }

  Future<List<WhatsappFlowOption>> listWhatsappFlows() async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.whatsappFlows,
    );
    final rawList = _extractList(response, keys: ['flows', 'items']);
    final flows = _parseList(rawList, WhatsappFlowOption.fromJson, 'flow');
    return flows.where((f) => f.isSelectable).toList();
  }

  String? _nonAll(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    if (trimmed.isEmpty || trimmed.toLowerCase() == 'all') return null;
    return trimmed;
  }

  Map<String, dynamic> _extractDataMap(dynamic response) {
    final resMap = _toMap(response);
    if (resMap['data'] is Map) {
      return _toMap(resMap['data']);
    }
    return resMap;
  }

  List<dynamic> _extractList(dynamic response, {List<String> keys = const []}) {
    if (response is List) return response;
    final resMap = _toMap(response);
    final data = resMap['data'];
    if (data is List) return data;
    if (data is Map) {
      final nested = _toMap(data);
      for (final k in keys) {
        if (nested[k] is List) return nested[k] as List<dynamic>;
      }
    }
    for (final k in keys) {
      if (resMap[k] is List) return resMap[k] as List<dynamic>;
    }
    return const [];
  }

  List<T> _parseList<T>(
    List<dynamic> rawList,
    T Function(Map<String, dynamic>) fromJson,
    String label,
  ) {
    final items = <T>[];
    for (final item in rawList) {
      if (item is Map) {
        try {
          items.add(fromJson(_toMap(item)));
        } catch (e, st) {
          developer.log(
            'Failed to parse $label: $e',
            error: e,
            stackTrace: st,
            name: 'TEMPLATES_REPO',
          );
        }
      }
    }
    return items;
  }

  Map<String, dynamic> _toMap(dynamic response) {
    if (response is Map<String, dynamic>) return response;
    if (response is Map) return Map<String, dynamic>.from(response);
    if (response is String && response.trim().startsWith('{')) {
      try {
        final decoded = jsonDecode(response);
        if (decoded is Map) return Map<String, dynamic>.from(decoded);
      } catch (_) {}
    }
    return <String, dynamic>{};
  }
}
