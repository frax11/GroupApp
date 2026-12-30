import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:group_app/model/objects/user_obj.dart';

class UserService {
  final _users = FirebaseFirestore.instance.collection('users');
  final _auth = FirebaseAuth.instance;

  Stream<UserObj?> userProfileStream(String uid) {
    return _users.doc(uid).snapshots().map((doc) {
      final data = doc.data();
      if (!doc.exists || data == null) return null;
      return UserObj.fromMap(data, fallbackUid: doc.id);
    });
  }

  Future<UserCredential> signIn(String email, String password) {
    return _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password.trim(),
    );
  }

  Future<void> sendResetPassword(String email) {
    return _auth.sendPasswordResetEmail(email: email.trim());
  }

  Future<void> resetPassword(String code, String newPassword) {
    return _auth.confirmPasswordReset(code: code, newPassword: newPassword);
  }

  Future<UserCredential> register(
    String email,
    String password,
    String nickname,
  ) async {
    final cleanNickname = nickname.trim();
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password.trim(),
    );

    final user = credential.user;
    if (user != null) {
      await user.updateDisplayName(cleanNickname);
      await user.reload();
      final updatedUser = _auth.currentUser ?? user;

      await _addUser(
        UserObj(
          uid: updatedUser.uid,
          email: updatedUser.email ?? email.trim(),
          nickname: updatedUser.displayName ?? cleanNickname,
        ),
      );
    }
    return credential;
  }

  Future<void> _addUser(UserObj user) {
    return _users.doc(user.uid).set(user.toMap(), SetOptions(merge: true));
  }

  Future<void> setEmail(UserObj user) {
    return _users.doc(user.uid).set({
      'email': user.email,
    }, SetOptions(merge: true));
  }

  Future<void> setNickName(UserObj user) {
    return _users.doc(user.uid).set({
      'nickname': user.nickname,
    }, SetOptions(merge: true));
  }

  Future<void> logOut() => _auth.signOut();
}
