import 'package:flutter/foundation.dart';

@immutable
class AppNotification {
  final String id;
  final String title;
  final String message;
  final String senderId;
  final String recipientId;
  final DateTime createdAt;
  final bool isRead;

  const AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.senderId,
    required this.recipientId,
    required this.createdAt,
    this.isRead = false,
  });

  /// Convert Realtime Database map → AppNotification
  factory AppNotification.fromMap(Map<String, dynamic> map) {
    final rawDate = map['createdAt'];

    // Safely parse createdAt from different types
    DateTime createdAt;
    try {
      if (rawDate is int) {
        // timestamp in milliseconds
        createdAt = DateTime.fromMillisecondsSinceEpoch(rawDate);
      } else if (rawDate is String) {
        // parse ISO 8601 string
        createdAt = DateTime.parse(rawDate);
      } else {
        // fallback if null or unexpected type
        createdAt = DateTime.now();
      }
    } catch (_) {
      // fallback in case parsing fails
      createdAt = DateTime.now();
    }

    return AppNotification(
      id: map['id'] as String? ?? '',
      title: map['title'] as String? ?? '',
      message: map['message'] as String? ?? '',
      senderId: map['senderId'] as String? ?? '',
      recipientId: map['recipientId'] as String? ?? '',
      createdAt: createdAt,
      isRead: map['isRead'] as bool? ?? false,
    );
  }

  /// Convert AppNotification → Realtime Database map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'message': message,
      'senderId': senderId,
      'recipientId': recipientId,
      // Save as ISO 8601 string for consistency
      'createdAt': createdAt.toIso8601String(),
      'isRead': isRead,
    };
  }

  /// Create a copy with modified fields
  AppNotification copyWith({
    String? id,
    String? title,
    String? message,
    String? senderId,
    String? recipientId,
    DateTime? createdAt,
    bool? isRead,
  }) {
    return AppNotification(
      id: id ?? this.id,
      title: title ?? this.title,
      message: message ?? this.message,
      senderId: senderId ?? this.senderId,
      recipientId: recipientId ?? this.recipientId,
      createdAt: createdAt ?? this.createdAt,
      isRead: isRead ?? this.isRead,
    );
  }
}
