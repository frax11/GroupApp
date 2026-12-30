import 'package:cloud_firestore/cloud_firestore.dart';

class EventObj {
  final String id;
  final String title;
  final String? description;
  final String category;
  final DateTime start;
  final DateTime? createdAt;
  final GeoPoint? place;
  final List<String>? participants;
  final int? maxParticipants;
  String createdBy;

  EventObj({
    required this.id,
    required this.title,
    this.place,
    this.createdAt,
    required this.start,
    required this.category,
    this.description,
    this.participants,
    this.maxParticipants,
    required this.createdBy,
  });

  factory EventObj.fromMap(
    String id,
    Map<String, dynamic> data, {
    GeoPoint? fallbackPlace,
  }) {
    DateTime? asDateTime(dynamic value) {
      if (value is Timestamp) return value.toDate();
      if (value is DateTime) return value;
      return null;
    }

    final dateTime = asDateTime(data['dateTime']);
    final rawPlace = data['place'];

    return EventObj(
      id: id,
      title: (data['title'] ?? '').toString(),
      description: data['description'] as String?,
      category: (data['category'] ?? 'hangout').toString(),
      place: rawPlace is GeoPoint ? rawPlace : fallbackPlace,
      createdAt: asDateTime(data['createdAt']),
      start: dateTime ?? DateTime.now(),
      maxParticipants: (data['maxParticipants'] as num?)?.toInt(),
      participants: List<String>.from(data['participants'] ?? const []),
      createdBy: data['createdBy'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'dateTime': Timestamp.fromDate(start),
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
      'place': place,
      'participants': participants ?? const <String>[],
      'maxParticipants': maxParticipants,
      'createdBy' : createdBy,
    };
  }
}
