import 'package:cloud_firestore/cloud_firestore.dart';

class EventObj {
  final String id;
  final String title;
  final DateTime? start;
  final DateTime? end;
  final DateTime? createdAt;
  final GeoPoint? place;

  EventObj({
    required this.id,
    required this.title,
    this.place,
    this.createdAt,
    this.start,
    this.end,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'place': place,
      'start': start != null
          ? Timestamp.fromDate(start!)
          : Timestamp.now().toDate(),
      'end': end != null
          ? Timestamp.fromDate(end!)
          : Timestamp.fromDate((DateTime.now().add(const Duration(days: 1)))),
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
    };
  }
}
