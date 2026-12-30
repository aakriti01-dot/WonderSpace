import 'package:cloud_firestore/cloud_firestore.dart';

class SessionModel {
  final String id;
  final String ownerUid;
  final List<String> childIds;
  final String activityId;
  final String activityTitle;
  final DateTime scheduledAt;
  final int durationMinutes;
  final String notes;
  final String status;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const SessionModel({
    required this.id,
    required this.ownerUid,
    required this.childIds,
    required this.activityId,
    required this.activityTitle,
    required this.scheduledAt,
    required this.durationMinutes,
    this.notes = '',
    this.status = 'planned',
    this.createdAt,
    this.updatedAt,
  });

  factory SessionModel.fromMap(
    String id,
    Map<String, dynamic> data,
  ) {
    DateTime parseDate(dynamic value) {
      if (value is DateTime) return value;
      if (value is Timestamp) return value.toDate();
      if (value is String) {
        return DateTime.tryParse(value) ?? DateTime.now();
      }
      return DateTime.now();
    }

    DateTime? parseOptionalDate(dynamic value) {
      if (value == null) return null;
      if (value is DateTime) return value;
      return parseDate(value);
    }

    return SessionModel(
      id: id,
      ownerUid: data['ownerUid'] as String? ?? '',
      childIds: List<String>.from(data['childIds'] ?? []),
      activityId: data['activityId'] as String? ?? '',
      activityTitle: data['activityTitle'] as String? ?? '',
      scheduledAt: parseDate(data['scheduledAt']),
      durationMinutes: (data['durationMinutes'] as num?)?.toInt() ?? 0,
      notes: data['notes'] as String? ?? '',
      status: data['status'] as String? ?? 'planned',
      createdAt: parseOptionalDate(data['createdAt']),
      updatedAt: parseOptionalDate(data['updatedAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'ownerUid': ownerUid,
      'childIds': childIds,
      'activityId': activityId,
      'activityTitle': activityTitle,
      'scheduledAt': scheduledAt,
      'durationMinutes': durationMinutes,
      'notes': notes,
      'status': status,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  SessionModel copyWith({
    String? id,
    String? ownerUid,
    List<String>? childIds,
    String? activityId,
    String? activityTitle,
    DateTime? scheduledAt,
    int? durationMinutes,
    String? notes,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SessionModel(
      id: id ?? this.id,
      ownerUid: ownerUid ?? this.ownerUid,
      childIds: childIds ?? this.childIds,
      activityId: activityId ?? this.activityId,
      activityTitle: activityTitle ?? this.activityTitle,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
