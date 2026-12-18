import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserObj {
  final String uid;
  final String? nickname;
  final String? email;
  final DateTime? createdAt;

  UserObj({required this.uid, this.nickname, this.email, this.createdAt});

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      if (nickname != null) 'name': nickname,
      if (email != null) 'email': email,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
    };
  }
}
