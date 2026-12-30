enum DeletionRequestStatus {
  pending('pending'),
  completed('completed'),
  rejected('rejected');

  const DeletionRequestStatus(this.value);
  final String value;

  static DeletionRequestStatus fromString(String? value) {
    return DeletionRequestStatus.values.firstWhere(
      (e) => e.value == value,
      orElse: () => DeletionRequestStatus.pending,
    );
  }
}

class DeletionRequest {
  const DeletionRequest({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userEmail,
    this.reason = '',
    required this.status,
    this.requestedAt,
    this.reviewedBy,
    this.reviewedAt,
  });

  final String id;
  final String userId;
  final String userName;
  final String userEmail;
  final String reason;
  final DeletionRequestStatus status;
  final DateTime? requestedAt;
  final String? reviewedBy;
  final DateTime? reviewedAt;

  factory DeletionRequest.fromMap(String id, Map<String, dynamic> map) {
    DateTime? parseDt(dynamic v) {
      if (v is DateTime) return v;
      if (v is String) return DateTime.tryParse(v);
      return null;
    }

    return DeletionRequest(
      id: id,
      userId: map['userId'] as String? ?? id,
      userName: map['userName'] as String? ?? '',
      userEmail: map['userEmail'] as String? ?? '',
      reason: map['reason'] as String? ?? '',
      status: DeletionRequestStatus.fromString(map['status'] as String?),
      requestedAt: parseDt(map['requestedAt']),
      reviewedBy: map['reviewedBy'] as String?,
      reviewedAt: parseDt(map['reviewedAt']),
    );
  }
}
