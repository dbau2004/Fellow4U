import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/message.dart';
import '../models/conversation.dart';

class ChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ========================
  // MESSAGE APIs (CRUD)
  // ========================

  /// Gửi tin nhắn mới
  /// POST /messages
  Future<bool> sendMessage({
    required String conversationId,
    required String senderId,
    required String senderName,
    required String text,
    String? senderAvatar,
    List<String>? imageUrls,
  }) async {
    try {
      final messageId = _firestore.collection('messages').doc().id;
      final now = DateTime.now();

      final message = Message(
        id: messageId,
        conversationId: conversationId,
        senderId: senderId,
        senderName: senderName,
        senderAvatar: senderAvatar,
        text: text,
        imageUrls: imageUrls,
        createdAt: now,
      );

      // Add message to messages collection
      await _firestore
          .collection('messages')
          .doc(messageId)
          .set(message.toMap());

      // Update conversation's last message
      await _firestore.collection('conversations').doc(conversationId).update({
        'lastMessage': text,
        'lastSenderId': senderId,
        'lastMessageTime': now,
        'updatedAt': now,
      });

      debugPrint('✅ Message sent: $messageId');
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi gửi tin nhắn: $e');
      return false;
    }
  }

  /// Lấy messages của conversation
  /// GET /conversations/{conversationId}
  Future<List<Message>> getConversationMessages(
    String conversationId, {
    int limit = 50,
  }) async {
    try {
      final snapshot =
          await _firestore
              .collection('messages')
              .where('conversationId', isEqualTo: conversationId)
              .orderBy('createdAt', descending: true)
              .limit(limit)
              .get();

      return snapshot.docs.map((doc) => Message.fromMap(doc.data())).toList();
    } catch (e) {
      debugPrint('❌ Lỗi lấy messages: $e');
      return [];
    }
  }

  /// Lấy messages real-time (stream)
  Stream<List<Message>> getConversationMessagesStream(
    String conversationId, {
    int limit = 50,
  }) {
    return _firestore
        .collection('messages')
        .where('conversationId', isEqualTo: conversationId)
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((doc) => Message.fromMap(doc.data())).toList(),
        );
  }

  /// Xóa tin nhắn
  /// DELETE /messages/{messageId}
  Future<bool> deleteMessage(String messageId) async {
    try {
      await _firestore.collection('messages').doc(messageId).delete();
      debugPrint('✅ Message deleted: $messageId');
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi xóa tin nhắn: $e');
      return false;
    }
  }

  /// Update tin nhắn (chỉnh sửa)
  Future<bool> updateMessage(
    String messageId,
    Map<String, dynamic> updates,
  ) async {
    try {
      updates['updatedAt'] = DateTime.now();
      await _firestore.collection('messages').doc(messageId).update(updates);
      debugPrint('✅ Message updated: $messageId');
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi update tin nhắn: $e');
      return false;
    }
  }

  /// Mark message as read
  Future<bool> markMessageAsRead(String messageId) async {
    try {
      await _firestore.collection('messages').doc(messageId).update({
        'isRead': true,
        'readAt': DateTime.now(),
      });
      debugPrint('✅ Message marked as read: $messageId');
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi mark as read: $e');
      return false;
    }
  }

  // ========================
  // CONVERSATION APIs (CRUD)
  // ========================

  /// Tạo direct message conversation
  Future<String?> createDirectConversation(
    String userId1,
    String userId2,
  ) async {
    try {
      // Check if conversation already exists
      final existing =
          await _firestore
              .collection('conversations')
              .where('type', isEqualTo: 'direct')
              .where('participantIds', arrayContains: userId1)
              .get();

      for (var doc in existing.docs) {
        final conv = Conversation.fromMap(doc.data());
        if (conv.participantIds.contains(userId2)) {
          debugPrint('⚠️ Conversation already exists: ${doc.id}');
          return doc.id;
        }
      }

      // Create new conversation
      final conversationId = _firestore.collection('conversations').doc().id;
      final now = DateTime.now();

      final conversation = Conversation(
        id: conversationId,
        type: 'direct',
        participantIds: [userId1, userId2],
        lastMessage: '',
        lastSenderId: '',
        lastMessageTime: now,
        unreadStatus: {userId1: false, userId2: false},
        createdAt: now,
      );

      await _firestore
          .collection('conversations')
          .doc(conversationId)
          .set(conversation.toMap());

      debugPrint('✅ Direct conversation created: $conversationId');
      return conversationId;
    } catch (e) {
      debugPrint('❌ Lỗi tạo conversation: $e');
      return null;
    }
  }

  /// Tạo group conversation
  Future<String?> createGroupConversation({
    required String groupName,
    required List<String> memberIds,
    String? groupAvatar,
  }) async {
    try {
      final conversationId = _firestore.collection('conversations').doc().id;
      final now = DateTime.now();

      final unreadStatus = <String, bool>{};
      for (var memberId in memberIds) {
        unreadStatus[memberId] = false;
      }

      final conversation = Conversation(
        id: conversationId,
        type: 'group',
        participantIds: memberIds,
        groupName: groupName,
        groupAvatar: groupAvatar,
        lastMessage: '',
        lastSenderId: '',
        lastMessageTime: now,
        unreadStatus: unreadStatus,
        createdAt: now,
      );

      await _firestore
          .collection('conversations')
          .doc(conversationId)
          .set(conversation.toMap());

      debugPrint('✅ Group conversation created: $conversationId');
      return conversationId;
    } catch (e) {
      debugPrint('❌ Lỗi tạo group conversation: $e');
      return null;
    }
  }

  /// Lấy chi tiết conversation
  Future<Conversation?> getConversation(String conversationId) async {
    try {
      final doc =
          await _firestore
              .collection('conversations')
              .doc(conversationId)
              .get();

      if (doc.exists) {
        return Conversation.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      debugPrint('❌ Lỗi lấy conversation: $e');
      return null;
    }
  }

  /// Lấy danh sách conversations của user
  /// GET /users/{uid}/conversations
  Future<List<Conversation>> getUserConversations(String userId) async {
    try {
      final snapshot =
          await _firestore
              .collection('conversations')
              .where('participantIds', arrayContains: userId)
              .orderBy('lastMessageTime', descending: true)
              .get();

      return snapshot.docs
          .map((doc) => Conversation.fromMap(doc.data()))
          .toList();
    } catch (e) {
      debugPrint('❌ Lỗi lấy user conversations: $e');
      return [];
    }
  }

  /// Lấy danh sách conversations của user (real-time stream)
  Stream<List<Conversation>> getUserConversationsStream(String userId) {
    return _firestore
        .collection('conversations')
        .where('participantIds', arrayContains: userId)
        .orderBy('lastMessageTime', descending: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map((doc) => Conversation.fromMap(doc.data()))
                  .toList(),
        );
  }

  /// Update conversation
  Future<bool> updateConversation(
    String conversationId,
    Map<String, dynamic> updates,
  ) async {
    try {
      updates['updatedAt'] = DateTime.now();
      await _firestore
          .collection('conversations')
          .doc(conversationId)
          .update(updates);
      debugPrint('✅ Conversation updated: $conversationId');
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi update conversation: $e');
      return false;
    }
  }

  /// Xóa conversation
  Future<bool> deleteConversation(String conversationId) async {
    try {
      // Delete all messages in this conversation
      final messages =
          await _firestore
              .collection('messages')
              .where('conversationId', isEqualTo: conversationId)
              .get();

      for (var doc in messages.docs) {
        await doc.reference.delete();
      }

      // Delete conversation
      await _firestore.collection('conversations').doc(conversationId).delete();

      debugPrint('✅ Conversation deleted: $conversationId');
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi xóa conversation: $e');
      return false;
    }
  }

  // ========================
  // CONVERSATION MEMBER APIs
  // ========================

  /// Thêm member vào group conversation
  Future<bool> addMemberToGroup(String conversationId, String userId) async {
    try {
      final conv = await getConversation(conversationId);
      if (conv == null) {
        throw Exception('Conversation không tồn tại');
      }

      if (conv.participantIds.contains(userId)) {
        debugPrint('⚠️ User $userId đã là member');
        return false;
      }

      final participants = conv.participantIds;
      participants.add(userId);

      await updateConversation(conversationId, {
        'participantIds': participants,
        'unreadStatus': {...conv.unreadStatus, userId: false},
      });

      debugPrint('✅ Member added to group: $userId');
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi add member to group: $e');
      return false;
    }
  }

  /// Xóa member khỏi group conversation
  Future<bool> removeMemberFromGroup(
    String conversationId,
    String userId,
  ) async {
    try {
      final conv = await getConversation(conversationId);
      if (conv == null) {
        throw Exception('Conversation không tồn tại');
      }

      if (!conv.participantIds.contains(userId)) {
        debugPrint('⚠️ User $userId không phải member');
        return false;
      }

      final participants = conv.participantIds;
      participants.remove(userId);

      final unreadStatus = Map<String, bool>.from(conv.unreadStatus);
      unreadStatus.remove(userId);

      await updateConversation(conversationId, {
        'participantIds': participants,
        'unreadStatus': unreadStatus,
      });

      debugPrint('✅ Member removed from group: $userId');
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi remove member from group: $e');
      return false;
    }
  }

  // ========================
  // UNREAD STATUS APIs
  // ========================

  /// Mark conversation as read for user
  Future<bool> markConversationAsRead(
    String conversationId,
    String userId,
  ) async {
    try {
      final conv = await getConversation(conversationId);
      if (conv == null) {
        throw Exception('Conversation không tồn tại');
      }

      final unreadStatus = Map<String, bool>.from(conv.unreadStatus);
      unreadStatus[userId] = false;

      await updateConversation(conversationId, {'unreadStatus': unreadStatus});

      debugPrint('✅ Conversation marked as read for $userId');
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi mark as read: $e');
      return false;
    }
  }

  /// Mark all messages as read for a conversation
  Future<bool> markAllMessagesAsRead(String conversationId) async {
    try {
      final messages = await getConversationMessages(conversationId);
      for (var message in messages) {
        if (!message.isRead) {
          await markMessageAsRead(message.id);
        }
      }
      debugPrint('✅ All messages marked as read');
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi mark all as read: $e');
      return false;
    }
  }

  // ========================
  // SEARCH APIs
  // ========================

  /// Tìm kiếm conversations theo tên
  Future<List<Conversation>> searchConversations(
    String userId,
    String query,
  ) async {
    try {
      final conversations = await getUserConversations(userId);

      // Filter conversations by group name or other user's name
      return conversations
          .where(
            (conv) =>
                conv.groupName?.toLowerCase().contains(query.toLowerCase()) ??
                false,
          )
          .toList();
    } catch (e) {
      debugPrint('❌ Lỗi search conversations: $e');
      return [];
    }
  }

  /// Tìm kiếm messages trong conversation
  Future<List<Message>> searchMessagesInConversation(
    String conversationId,
    String query,
  ) async {
    try {
      final messages = await getConversationMessages(
        conversationId,
        limit: 1000,
      );

      return messages
          .where((msg) => msg.text.toLowerCase().contains(query.toLowerCase()))
          .toList();
    } catch (e) {
      debugPrint('❌ Lỗi search messages: $e');
      return [];
    }
  }

  // ========================
  // STATISTICS APIs
  // ========================

  /// Lấy số unread conversations
  Future<int> getUnreadConversationCount(String userId) async {
    try {
      final conversations = await getUserConversations(userId);
      int unreadCount = 0;
      for (var conv in conversations) {
        if (conv.isUnreadFor(userId)) {
          unreadCount++;
        }
      }
      return unreadCount;
    } catch (e) {
      debugPrint('❌ Lỗi get unread count: $e');
      return 0;
    }
  }

  /// Lấy tổng số messages trong conversation
  Future<int> getMessageCount(String conversationId) async {
    try {
      final snapshot =
          await _firestore
              .collection('messages')
              .where('conversationId', isEqualTo: conversationId)
              .count()
              .get();

      return snapshot.count ?? 0;
    } catch (e) {
      debugPrint('❌ Lỗi get message count: $e');
      return 0;
    }
  }
}
