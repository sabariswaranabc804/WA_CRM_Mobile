// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
// import 'package:wa_crm_mobile/core/constants/app_colors.dart';
// import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
// import 'package:wa_crm_mobile/core/network/realtime_service.dart';
// import 'package:wa_crm_mobile/features/chat/data/chat_repository.dart';
// import 'package:wa_crm_mobile/features/chat/domain/models/chat_conversation.dart';
// import 'package:wa_crm_mobile/features/chat/domain/models/chat_message.dart';
// import 'package:wa_crm_mobile/features/chat/domain/models/chat_params.dart';
// import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_controller.dart';
// import 'package:wa_crm_mobile/features/chat/presentation/widgets/chat_message_bubble.dart';
// import 'package:wa_crm_mobile/features/chat/presentation/widgets/template_picker_sheet.dart';
// import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

// class ChatThreadScreen extends ConsumerStatefulWidget {
//   final ChatConversation conversation;

//   const ChatThreadScreen({super.key, required this.conversation});

//   @override
//   ConsumerState<ChatThreadScreen> createState() => _ChatThreadScreenState();
// }

// class _ChatThreadScreenState extends ConsumerState<ChatThreadScreen> {
//   static const _pollInterval = Duration(seconds: 15);
//   final _scrollController = ScrollController();
//   final _composerController = TextEditingController();

//   late ChatConversation _conversation;
//   List<ChatMessage> _messages = [];
//   bool _loading = true;
//   bool _loadingOlder = false;
//   bool _sending = false;
//   bool _isNoteMode = false;
//   int _page = 1;
//   int _totalPages = 1;
//   Timer? _pollTimer;

//   @override
//   void initState() {
//     super.initState();
//     _conversation = widget.conversation;
//     _scrollController.addListener(_onScroll);
//     _loadThread();
//     _startPolling();
//   }

//   @override
//   void dispose() {
//     _pollTimer?.cancel();
//     _scrollController.dispose();
//     _composerController.dispose();
//     super.dispose();
//   }

//   void _startPolling() {
//     _pollTimer?.cancel();
//     _pollTimer = Timer.periodic(_pollInterval, (_) => _pollNewMessages());
//   }

//   void _onScroll() {
//     if (_scrollController.position.pixels >=
//         _scrollController.position.maxScrollExtent - 200) {
//       _loadOlderMessages();
//     }
//   }

//   Future<void> _loadThread() async {
//     setState(() => _loading = true);

//     try {
//       final repo = ref.read(chatRepositoryProvider);
//       final response = await repo.getThread(_conversation.id, page: 1, limit: 50);
//       final fresh = await repo.getConversation(_conversation.id);

//       if (!mounted) return;
//       setState(() {
//         _messages = response.data;
//         _page = response.pagination?.page ?? 1;
//         _totalPages = response.pagination?.totalPages ?? 1;
//         _conversation = fresh;
//         _loading = false;
//       });

//       // Mark conversation as read
//       unawaited(repo.markRead(_conversation.id));
//     } catch (_) {
//       if (!mounted) return;
//       setState(() => _loading = false);
//     }
//   }

//   Future<void> _pollNewMessages() async {
//     if (_loading || _loadingOlder) return;

//     try {
//       final repo = ref.read(chatRepositoryProvider);
//       final response = await repo.getThread(_conversation.id, page: 1, limit: 30);

//       if (!mounted) return;
//       final existingIds = _messages.map((m) => m.id).toSet();
//       final newItems = response.data.where((m) => !existingIds.contains(m.id)).toList();

//       if (newItems.isNotEmpty) {
//         setState(() {
//           _messages = [...newItems, ..._messages];
//         });
//       }
//     } catch (_) {}
//   }

//   Future<void> _loadOlderMessages() async {
//     if (_loadingOlder || _loading || _page >= _totalPages) return;

//     setState(() => _loadingOlder = true);

//     try {
//       final nextPage = _page + 1;
//       final repo = ref.read(chatRepositoryProvider);
//       final response = await repo.getThread(
//         _conversation.id,
//         page: nextPage,
//         limit: 50,
//       );

//       if (!mounted) return;
//       final existingIds = _messages.map((m) => m.id).toSet();
//       final newItems = response.data.where((m) => !existingIds.contains(m.id)).toList();

//       setState(() {
//         _messages = [..._messages, ...newItems];
//         _page = response.pagination?.page ?? nextPage;
//         _totalPages = response.pagination?.totalPages ?? _totalPages;
//         _loadingOlder = false;
//       });
//     } catch (_) {
//       if (!mounted) return;
//       setState(() => _loadingOlder = false);
//     }
//   }

//   Future<void> _send() async {
//     final text = _composerController.text.trim();
//     if (text.isEmpty || _sending) return;

//     _composerController.clear();
//     setState(() => _sending = true);

//     try {
//       final repo = ref.read(chatRepositoryProvider);

//       if (_isNoteMode) {
//         await repo.addNote(_conversation.id, text);
//         if (!mounted) return;
//         showAppSnack(context, 'Internal note saved');
//       } else {
//         await repo.sendReply(
//           SendReplyParams(
//             conversationId: _conversation.id,
//             body: text,
//           ),
//         );
//       }

//       // Reload thread
//       await _loadThread();
//       ref.read(chatControllerProvider.notifier).loadConversations(refresh: false);
//     } catch (e) {
//       if (!mounted) return;
//       showAppSnack(context, 'Failed to send: $e', isError: true);
//     } finally {
//       if (mounted) setState(() => _sending = false);
//     }
//   }

//   Future<void> _pickAndSendTemplate() async {
//     final template = await showModalBottomSheet<Map<String, dynamic>>(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (_) => const TemplatePickerSheet(),
//     );

//     if (template == null || !mounted) return;

//     setState(() => _sending = true);
//     try {
//       final repo = ref.read(chatRepositoryProvider);
//       final templateId = template['id'] as int?;

//       await repo.sendReply(
//         SendReplyParams(
//           conversationId: _conversation.id,
//           templateId: templateId,
//         ),
//       );

//       await _loadThread();
//       ref.read(chatControllerProvider.notifier).loadConversations(refresh: false);
//     } catch (e) {
//       if (!mounted) return;
//       showAppSnack(context, 'Failed to send template: $e', isError: true);
//     } finally {
//       if (mounted) setState(() => _sending = false);
//     }
//   }

//   Future<void> _closeConversation() async {
//     final confirm = await showDialog<bool>(
//       context: context,
//       builder: (ctx) => AlertDialog(
//         title: const Text('Close Conversation'),
//         content: const Text('Are you sure you want to mark this conversation as closed?'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.of(ctx).pop(false),
//             child: const Text('Cancel'),
//           ),
//           FilledButton(
//             onPressed: () => Navigator.of(ctx).pop(true),
//             child: const Text('Close Chat'),
//           ),
//         ],
//       ),
//     );

//     if (confirm != true || !mounted) return;

//     try {
//       await ref.read(chatRepositoryProvider).closeConversation(_conversation.id);
//       if (!mounted) return;
//       showAppSnack(context, 'Conversation closed');
//       ref.read(chatControllerProvider.notifier).loadConversations(refresh: true);
//       Navigator.of(context).pop();
//     } catch (e) {
//       if (!mounted) return;
//       showAppSnack(context, 'Failed to close conversation: $e', isError: true);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     final canManageInbox = can(ref, 'inbox.assign');

//       // Real-time listener for incoming messages and notes
//       ref.listen<AsyncValue<RealtimeEvent>>(realtimeEventsProvider, (previous, next) {
//         final event = next.asData?.value;
//         if (event == null) return;

//         final convId = int.tryParse(event.data['conversation_id']?.toString() ?? '');
//         if (convId == _conversation.id) {
//           _pollNewMessages();
//         }
//       });

//       return Scaffold(
//         appBar: AppBar(
//           titleSpacing: 0,
//           title: Row(
//             children: [
//               AppAvatar(name: _conversation.title, id: _conversation.id, radius: 18),
//             const SizedBox(width: AppSpacing.sm),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     _conversation.title,
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//                   ),
//                   Text(
//                     _conversation.status == 'closed' ? 'Closed' : 'Active',
//                     style: TextStyle(
//                       fontSize: 11,
//                       color: _conversation.status == 'closed'
//                           ? AppColors.neutral
//                           : AppColors.primary500,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//         actions: [
//           if (canManageInbox && !_conversation.isClosed)
//             PopupMenuButton<String>(
//               icon: const Icon(Icons.more_vert),
//               onSelected: (val) {
//                 if (val == 'close') _closeConversation();
//               },
//               itemBuilder: (_) => [
//                 const PopupMenuItem(
//                   value: 'close',
//                   child: Row(
//                     children: [
//                       Icon(Icons.check_circle_outline, size: 18),
//                       SizedBox(width: 8),
//                       Text('Close Conversation'),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//         ],
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             if (!_conversation.canSendFreeForm) _sessionWindowBanner(context),
//             Expanded(
//               child: _loading
//                   ? const Center(child: AppLoader())
//                   : _messages.isEmpty
//                       ? Center(
//                           child: Text(
//                             'No messages in this conversation yet.',
//                             style: TextStyle(color: AppColors.subtitle(context)),
//                           ),
//                         )
//                       : ListView.builder(
//                           controller: _scrollController,
//                           reverse: true,
//                           padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
//                           itemCount: _messages.length + (_loadingOlder ? 1 : 0),
//                           itemBuilder: (context, index) {
//                             if (index >= _messages.length) {
//                               return const Padding(
//                                 padding: EdgeInsets.all(AppSpacing.md),
//                                 child: Center(
//                                   child: SizedBox(
//                                     width: 20,
//                                     height: 20,
//                                     child: CircularProgressIndicator(strokeWidth: 2),
//                                   ),
//                                 ),
//                               );
//                             }
//                             return ChatMessageBubble(message: _messages[index]);
//                           },
//                         ),
//             ),
//             _buildComposer(context, isDark),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _sessionWindowBanner(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
//       color: AppColors.warning.withValues(alpha: 0.12),
//       child: Row(
//         children: [
//           const Icon(Icons.access_time_filled_rounded, color: AppColors.warning, size: 18),
//           const SizedBox(width: AppSpacing.sm),
//           Expanded(
//             child: Text(
//               '24h WhatsApp session window closed.',
//               style: TextStyle(
//                 fontSize: 12.5,
//                 fontWeight: FontWeight.w500,
//                 color: Theme.of(context).colorScheme.onSurface,
//               ),
//             ),
//           ),
//           TextButton(
//             onPressed: _pickAndSendTemplate,
//             style: TextButton.styleFrom(
//               padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
//               visualDensity: VisualDensity.compact,
//             ),
//             child: Text(
//               'Use Template',
//               style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.primary600),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildComposer(BuildContext context, bool isDark) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.sm),
//       decoration: BoxDecoration(
//         color: _isNoteMode
//             ? (isDark ? AppColors.warning900.withValues(alpha: 0.2) : AppColors.warning50)
//             : AppColors.surface(context),
//         border: Border(top: BorderSide(color: AppColors.border(context))),
//       ),
//       child: Row(
//         children: [
//           IconButton(
//             tooltip: _isNoteMode ? 'Switch to Message' : 'Switch to Internal Note',
//             icon: Icon(
//               _isNoteMode ? Icons.edit_note_rounded : Icons.sticky_note_2_outlined,
//               color: _isNoteMode ? AppColors.warning : AppColors.neutral,
//             ),
//             onPressed: () {
//               setState(() => _isNoteMode = !_isNoteMode);
//             },
//           ),
//           if (!_isNoteMode)
//             IconButton(
//               tooltip: 'Templates',
//               icon: Icon(Icons.bookmark_border_rounded, color: AppColors.secondary500),
//               onPressed: _pickAndSendTemplate,
//             ),
//           Expanded(
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
//               decoration: BoxDecoration(
//                 color: isDark ? AppColors.gray950 : AppColors.slate50,
//                 borderRadius: BorderRadius.circular(AppRadius.pill),
//                 border: Border.all(
//                   color: _isNoteMode ? AppColors.warning : AppColors.border(context),
//                 ),
//               ),
//               child: TextField(
//                 controller: _composerController,
//                 textCapitalization: TextCapitalization.sentences,
//                 keyboardType: TextInputType.multiline,
//                 maxLines: 4,
//                 minLines: 1,
//                 decoration: InputDecoration(
//                   hintText: _isNoteMode ? 'Add internal note...' : 'Type a message...',
//                   hintStyle: TextStyle(fontSize: 14, color: AppColors.subtitle(context)),
//                   border: InputBorder.none,
//                   enabledBorder: InputBorder.none,
//                   focusedBorder: InputBorder.none,
//                   filled: false,
//                   contentPadding: const EdgeInsets.symmetric(vertical: 10),
//                 ),
//                 onSubmitted: (_) => _send(),
//               ),
//             ),
//           ),
//           const SizedBox(width: 4),
//           IconButton.filled(
//             tooltip: _isNoteMode ? 'Save Note' : 'Send',
//             icon: _sending
//                 ? const SizedBox(
//                     width: 18,
//                     height: 18,
//                     child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
//                   )
//                 : Icon(_isNoteMode ? Icons.check_rounded : Icons.send_rounded, size: 18),
//             style: IconButton.styleFrom(
//               backgroundColor: _isNoteMode ? AppColors.warning : AppColors.primary500,
//               foregroundColor: Colors.white,
//             ),
//             onPressed: _sending ? null : _send,
//           ),
//         ],
//       ),
//     );
//   }
// }
