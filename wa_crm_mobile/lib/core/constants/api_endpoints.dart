/// Canonical API endpoints for the Bulk Chat server (v1).
class ApiEndpoints {
  static String baseUrl =
      "https://bulkchat360.akilamtechnologynexus.com/api/v1";
  //  "https://confidentiality-female-upgrades-swap.trycloudflare.com/api/v1";
  // "https://assistant-served-million-onto.trycloudflare.com/api/v1";

  // Auth
  static const String login = '/auth/login';
  static const String refresh = '/auth/refresh';
  static const String logout = '/auth/logout';
  static const String me = '/auth/me';
  static const String changePassword = '/auth/change-password';
  static const String deleteAccount = '/auth/delete-account';

  // Realtime
  static const String realtimeStream = '/realtime/stream';

  // Conversations & Messages
  static const String conversations = '/conversations';
  static const String conversationCounts = '/conversations/counts';
  static const String unreadCount = '/conversations/unread-count';
  static const String startConversation = '/conversations/start';
  static String conversation(Object id) => '/conversations/$id';
  static String conversationThread(Object id) => '/conversations/$id/thread';
  static String conversationMessages(Object id) =>
      '/conversations/$id/messages';
  static String conversationReply(Object id) => '/conversations/$id/reply';
  static String conversationNotes(Object id) => '/conversations/$id/notes';
  static String conversationNote(Object id, Object noteId) =>
      '/conversations/$id/notes/$noteId';
  static String conversationAssign(Object id) => '/conversations/$id/assign';
  static String conversationStatus(Object id) => '/conversations/$id/status';
  static String conversationClose(Object id) => '/conversations/$id/close';
  static String conversationRead(Object id) => '/conversations/$id/read';
  static String conversationTags(Object id) => '/conversations/$id/tags';
  static String conversationTag(Object id, Object tagId) =>
      '/conversations/$id/tags/$tagId';
  static String conversationContact(Object id) => '/conversations/$id/contact';
  static const String inboxTags = '/inbox/tags';
  static String messageMedia(Object messageId) =>
      '/conversations/messages/$messageId/media';
  static String messageMediaInfo(Object messageId) =>
      '/conversations/messages/$messageId/media/info';

  // Contacts & Segments
  static const String contacts = '/contacts';
  static const String contactTags = '/contacts/tags';
  static const String contactLists = '/contacts/lists';
  static const String crmDocuments = '/crm/documents';
  static String crmDocument(Object id) => '/crm/documents/$id';
  static String contact(Object id) => '/contacts/$id';
  static String contactList(Object id) => '/contacts/lists/$id';
  static String contactListPreview(Object id) => '/contacts/lists/$id/preview';

  // Campaigns
  static const String campaigns = '/campaigns';
  static String campaign(int id) => '/campaigns/$id';
  static String campaignStats(int id) => '/campaigns/$id/stats';
  static String campaignRecipients(int id) => '/campaigns/$id/recipients';
  static String campaignLaunch(int id) => '/campaigns/$id/launch';
  static String campaignPause(int id) => '/campaigns/$id/pause';
  static String campaignCancel(int id) => '/campaigns/$id/cancel';

  // Templates
  static const String templates = '/templates';
  static const String syncTemplates = '/templates/sync';
  static const String templateHeaderMedia = '/templates/header-media';
  static String template(int id) => '/templates/$id';
  static String templateSubmit(int id) => '/templates/$id/submit';
  static String templateStatus(int id) => '/templates/$id/status';
  static String templateDuplicate(int id) => '/templates/$id/duplicate';
  static const String whatsappFlows = '/whatsapp-flows';

  // Teams, Channels, Notifications
  static const String channelAccounts = '/channel-accounts';
  static const String users = '/users';
  static const String teams = '/teams';
  static const String notifications = '/notifications';
  static const String notificationsUnreadCount = '/notifications/unread-count';
  static const String notificationsReadAll = '/notifications/read-all';
  static String notificationRead(int id) => '/notifications/$id/read';

  // CRM
  static const String crmDashboard = '/crm/dashboard';
  static const String crmLeads = '/crm/leads';
  static const String crmLeadsStats = '/crm/leads/stats';
  static const String crmLeadsImport = '/crm/leads/import';
  static String crmLead(Object id) => '/crm/leads/$id';
  static String crmLeadConvert(Object id) => '/crm/leads/$id/convert';
  static const String crmSettings = '/crm/settings';
  static const String crmDocumentsStats = '/crm/documents/stats';
  static const String crmDocumentsTags = '/crm/documents/tags';
  static const String crmReports = '/crm/reports';
  static const String crmReportsExport = '/crm/reports/export';
  static const String crmTasks = '/crm/activities/tasks';
  static const String crmTasksSummary = '/crm/activities/tasks/summary';
  static const String crmCalls = '/crm/activities/calls';
  static String crmTask(Object id) => '/crm/activities/tasks/$id';

  // Deals (Pipeline / Kanban) & Pipelines
  static const String deals = '/leads';
  static const String dealsBoard = '/leads/board';
  static const String dealsStats = '/leads/stats';
  static const String dealsWorkload = '/leads/workload';
  static String deal(Object id) => '/leads/$id';
  static String dealStage(Object id) => '/leads/$id/stage';
  static String dealAssign(Object id) => '/leads/$id/assign';
  static String dealClose(Object id) => '/leads/$id/close';
  static String dealActivities(Object id) => '/leads/$id/activities';
  static String dealTasks(Object id) => '/leads/$id/tasks';
  static const String pipelines = '/pipelines';
  static const String pipelinePresets = '/pipelines/presets';
  static const String pipelineFromPreset = '/pipelines/from-preset';
  static const String pipelineRules = '/pipelines/rules';
  static String pipeline(Object id) => '/pipelines/$id';
  static String pipelineStages(Object id) => '/pipelines/$id/stages';
  static const String appointments = '/appointments';
  static String appointment(Object id) => '/appointments/$id';

  // Ads
  static const String adsAnalytics = '/ads/analytics';
  static const String adsCampaigns = '/ads/campaigns';
  static const String adsConversations = '/ads/conversations';
}
