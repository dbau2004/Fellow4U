class Trip {
  final String id;
  final String userId; // Trip owner/creator
  final String? guideId; // Optional guide hired for trip
  final String? destinationId;
  final String title;
  final String? description;
  final DateTime startDate;
  final DateTime endDate;
  final double? budget;
  final int? maxParticipants;
  final int? currentParticipants;
  final String status; // 'planning', 'ongoing', 'completed', 'cancelled'
  final List<String>? participantIds;
  final List<String>? itinerary;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Trip({
    required this.id,
    required this.userId,
    this.guideId,
    this.destinationId,
    required this.title,
    this.description,
    required this.startDate,
    required this.endDate,
    this.budget,
    this.maxParticipants,
    this.currentParticipants,
    this.status = 'planning',
    this.participantIds,
    this.itinerary,
    required this.createdAt,
    this.updatedAt,
  });

  /// Compute duration in days
  int get durationDays => endDate.difference(startDate).inDays + 1;

  /// Check if trip is active
  bool get isActive =>
      status == 'ongoing' ||
      (status == 'planning' && startDate.isAfter(DateTime.now()));

  /// Check if trip is in past
  bool get isPast => endDate.isBefore(DateTime.now());

  /// Convert Firestore document to Trip object
  factory Trip.fromMap(Map<String, dynamic> map) {
    return Trip(
      id: map['id'] as String? ?? '',
      userId: map['userId'] as String? ?? '',
      guideId: map['guideId'] as String?,
      destinationId: map['destinationId'] as String?,
      title: map['title'] as String? ?? '',
      description: map['description'] as String?,
      startDate: (map['startDate'] as dynamic)?.toDate() ?? DateTime.now(),
      endDate: (map['endDate'] as dynamic)?.toDate() ?? DateTime.now(),
      budget: (map['budget'] as num?)?.toDouble(),
      maxParticipants: map['maxParticipants'] as int?,
      currentParticipants: map['currentParticipants'] as int?,
      status: map['status'] as String? ?? 'planning',
      participantIds: List<String>.from(map['participantIds'] as List? ?? []),
      itinerary: List<String>.from(map['itinerary'] as List? ?? []),
      createdAt: (map['createdAt'] as dynamic)?.toDate() ?? DateTime.now(),
      updatedAt: (map['updatedAt'] as dynamic)?.toDate(),
    );
  }

  /// Convert Trip object to Firestore document
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'guideId': guideId,
      'destinationId': destinationId,
      'title': title,
      'description': description,
      'startDate': startDate,
      'endDate': endDate,
      'budget': budget,
      'maxParticipants': maxParticipants,
      'currentParticipants': currentParticipants,
      'status': status,
      'participantIds': participantIds ?? [],
      'itinerary': itinerary ?? [],
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  /// Create a copy with modifications
  Trip copyWith({
    String? id,
    String? userId,
    String? guideId,
    String? destinationId,
    String? title,
    String? description,
    DateTime? startDate,
    DateTime? endDate,
    double? budget,
    int? maxParticipants,
    int? currentParticipants,
    String? status,
    List<String>? participantIds,
    List<String>? itinerary,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Trip(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      guideId: guideId ?? this.guideId,
      destinationId: destinationId ?? this.destinationId,
      title: title ?? this.title,
      description: description ?? this.description,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      budget: budget ?? this.budget,
      maxParticipants: maxParticipants ?? this.maxParticipants,
      currentParticipants: currentParticipants ?? this.currentParticipants,
      status: status ?? this.status,
      participantIds: participantIds ?? this.participantIds,
      itinerary: itinerary ?? this.itinerary,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
