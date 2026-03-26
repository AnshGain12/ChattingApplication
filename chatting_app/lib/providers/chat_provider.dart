import 'package:appwrite/appwrite.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/message_model.dart';
import '../core/appwrite_constants.dart';
import '../services/appwrite_service.dart';
import 'dart:async';

final chatProvider = StateNotifierProvider<ChatNotifier, AsyncValue<List<MessageModel>>>((ref) {
  final databases = ref.read(appwriteDatabasesProvider);
  final realtime = ref.read(appwriteRealtimeProvider);
  return ChatNotifier(databases, realtime);
});

class ChatNotifier extends StateNotifier<AsyncValue<List<MessageModel>>> {
  final Databases _databases;
  final Realtime _realtime;
  RealtimeSubscription? _subscription;
  List<MessageModel> _messagesCache = [];

  ChatNotifier(this._databases, this._realtime) : super(const AsyncValue.loading()) {
    _initChat();
  }

  void _initChat() async {
    await _loadInitialMessages();
    _subscribeToRealtime();
  }

  Future<void> _loadInitialMessages() async {
    try {
      final documentList = await _databases.listDocuments(
        databaseId: AppwriteConstants.databaseId,
        collectionId: AppwriteConstants.messagesCollectionId,
        queries: [
          Query.orderDesc('createdAt'),
          Query.limit(100),
        ]
      );
      
      _messagesCache = documentList.documents
          .map((doc) => MessageModel.fromMap(doc.toMap()))
          .toList();
      state = AsyncValue.data(_messagesCache);
    } on AppwriteException catch (e, st) {
      state = AsyncValue.error(e.message ?? 'Failed to load messages', st);
    }
  }

  void _subscribeToRealtime() {
    _subscription = _realtime.subscribe([
      'databases.${AppwriteConstants.databaseId}.collections.${AppwriteConstants.messagesCollectionId}.documents'
    ]);

    _subscription!.stream.listen((response) {
      if (response.events.contains('databases.${AppwriteConstants.databaseId}.collections.${AppwriteConstants.messagesCollectionId}.documents.*.create')) {
        final newMessage = MessageModel.fromMap(response.payload);
        
        // Ensure UI updates without duplicates
        if (!_messagesCache.any((msg) => msg.id == newMessage.id)) {
           _messagesCache = [newMessage, ..._messagesCache];
           state = AsyncValue.data(_messagesCache);
        }
      } else if (response.events.contains('databases.${AppwriteConstants.databaseId}.collections.${AppwriteConstants.messagesCollectionId}.documents.*.delete')) {
        final deletedId = response.payload['\$id'];
        _messagesCache = _messagesCache.where((msg) => msg.id != deletedId).toList();
        state = AsyncValue.data(_messagesCache);
      }
    });
  }

  Future<void> sendMessage(String text, String userId, String senderEmail) async {
    try {
      await _databases.createDocument(
        databaseId: AppwriteConstants.databaseId,
        collectionId: AppwriteConstants.messagesCollectionId,
        documentId: ID.unique(),
        data: {
          'userId': userId,
          'text': text,
          'createdAt': DateTime.now().toUtc().toIso8601String(),
          'senderEmail': senderEmail,
        },
      );
      // Appwrite realtime event will append this to the list automatically!
    } on AppwriteException catch (e) {
      throw Exception(e.message ?? 'Error sending message');
    }
  }

  @override
  void dispose() {
    _subscription?.close();
    super.dispose();
  }
}
