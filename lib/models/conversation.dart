class Conversation {
  final String id;
  final String type; // 'direct' or 'group'
  final List<String> participantIds;
  final String? groupName;
  final String? groupAvatar;
  final String lastMessage;
  final String lastSenderId;
  final DateTime lastMessageTime;
  final Map<String, bool>
  unreadStatus; // Map of userId -> isUnread (for each participant)
  final DateTime createdAt;
  final DateTime? updatedAt;

  Conversation({
    required this.id,
    required this.type,
    required this.participantIds,
    this.groupName,
    this.groupAvatar,
    required this.lastMessage,
    required this.lastSenderId,
    required this.lastMessageTime,
    required this.unreadStatus,
    required this.createdAt,
    this.updatedAt,
  });

  /// Get other user ID in direct conversation
  String? getOtherUserId(String currentUserId) {
    if (type == 'direct' && participantIds.length == 2) {
      return participantIds.firstWhere(
        (id) => id != currentUserId,
        orElse: () => '',
      );
    }
    return null;
  }

  /// Get display name for conversation
  String getDisplayName({required String currentUserId}) {
    if (type == 'group') {
      return groupName ?? 'Group Chat';
    } else {
      // For direct chat, show other user's name or ID
      return getOtherUserId(currentUserId) ?? 'Unknown';
    }
  }

  /// Check if conversation is unread for user
  bool isUnreadFor(String userId) {
    return unreadStatus[userId] ?? false;
  }

  /// Convert Firestore document to Conversation object
  factory Conversation.fromMap(Map<String, dynamic> map) {
    return Conversation(
      id: map['id'] as String? ?? '',
      type: map['type'] as String? ?? 'direct',
      participantIds: List<String>.from(map['participantIds'] as List? ?? []),
      groupName: map['groupName'] as String?,
      groupAvatar: map['groupAvatar'] as String?,
      lastMessage: map['lastMessage'] as String? ?? '',
      lastSenderId: map['lastSenderId'] as String? ?? '',
      lastMessageTime:
          (map['lastMessageTime'] as dynamic)?.toDate() ?? DateTime.now(),
      unreadStatus: Map<String, bool>.from(map['unreadStatus'] as Map? ?? {}),
      createdAt: (map['createdAt'] as dynamic)?.toDate() ?? DateTime.now(),
      updatedAt: (map['updatedAt'] as dynamic)?.toDate(),
    );
  }

  /// Convert Conversation object to Firestore document
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type,
      'participantIds': participantIds,
      'groupName': groupName,
      'groupAvatar': groupAvatar,
      'lastMessage': lastMessage,
      'lastSenderId': lastSenderId,
      'lastMessageTime': lastMessageTime,
      'unreadStatus': unreadStatus,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  /// Create a copy with modifications
  Conversation copyWith({
    String? id,
    String? type,
    List<String>? participantIds,
    String? groupName,
    String? groupAvatar,
    String? lastMessage,
    String? lastSenderId,
    DateTime? lastMessageTime,
    Map<String, bool>? unreadStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Conversation(
      id: id ?? this.id,
      type: type ?? this.type,
      participantIds: participantIds ?? this.participantIds,
      groupName: groupName ?? this.groupName,
      groupAvatar: groupAvatar ?? this.groupAvatar,
      lastMessage: lastMessage ?? this.lastMessage,
      lastSenderId: lastSenderId ?? this.lastSenderId,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
      unreadStatus: unreadStatus ?? this.unreadStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
