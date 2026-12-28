import 'package:cloud_firestore/cloud_firestore.dart';

class UserObj {
  final String uid;
  final String nickname;
  final String email;
  final DateTime? createdAt;
  final List<String> eventsJoined;
  final List<String> eventsLiked;

  UserObj({
    required this.uid,
    required this.nickname,
    required this.email,
    this.createdAt,
    List<String>? eventsJoined,
    List<String>? eventsLiked,
  }) : eventsJoined = eventsJoined ?? <String>[],
       eventsLiked = eventsLiked ?? <String>[];

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'nickname': nickname,
      'email': email,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
      'eventsJoined': eventsJoined,
      'eventsLiked': eventsLiked,
    };
  }

  factory UserObj.fromMap(Map<String, dynamic> map, {String? fallbackUid}) {
    final rawCreatedAt = map['createdAt'];
    DateTime? parsedCreatedAt;
    if (rawCreatedAt is Timestamp) {
      parsedCreatedAt = rawCreatedAt.toDate();
    } else if (rawCreatedAt is DateTime) {
      parsedCreatedAt = rawCreatedAt;
    }

    return UserObj(
      uid: (map['uid'] as String?) ?? fallbackUid ?? '',
      nickname: (map['nickname'] as String?) ?? '',
      email: (map['email'] as String?) ?? '',
      createdAt: parsedCreatedAt,
      eventsJoined: List<String>.from(map['eventsJoined'] ?? const <String>[]),
      eventsLiked: List<String>.from(map['eventsLiked'] ?? const <String>[]),
    );
  }
}
