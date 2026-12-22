import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:group_app/UI/pages/auth/login_page.dart';
import 'package:group_app/model/objects/user_obj.dart';
import 'package:group_app/l10n/app_localizations.dart';

class UserService {
  final _users = FirebaseFirestore.instance.collection('users');
  final _auth = FirebaseAuth.instance;

  UserObj? _userFromDB(User? userData) {
    if (userData == null) {
      return null;
    }
    return UserObj(uid: userData.uid);
  }

  Stream<UserObj?> get user {
    return _auth.authStateChanges().map((userData) => _userFromDB(userData));
  }

  Future signIn(String email, String password, BuildContext context) async {
    try {
      return await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
    } on FirebaseAuthException catch (error, stackTrace) {
      debugPrint('Auth error [${error.code}]: ${error.message}');
      debugPrint('$stackTrace');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).loginError)),
        );
      }
      return Future.error(error);
    } catch (error, stackTrace) {
      debugPrint('Unexpected signIn error: $error');
      debugPrint('$stackTrace');
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text("Error")));
      }
      return null;
    }
  }

  Future sendResetPassword(String email, BuildContext context) async {
    try {
      return await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (error, stack) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.code)));
      }
      return Future.error(error, stack);
    }
  }

  Future resetPassword(
    String code,
    String newPassword,
    BuildContext context,
  ) async {
    try {
      return await _auth.confirmPasswordReset(
        code: code,
        newPassword: newPassword,
      );
    } on FirebaseAuthException catch (error, stack) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.code)));
      }
      return Future.error(error, stack);
    }
  }

  Future<UserCredential> register(
    String email,
    String password,
    String nickname,
    BuildContext context,
  ) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: email.trim(),
            password: password.trim(),
          );

      final user = credential.user;
      if (user != null) {
        await user.updateDisplayName(nickname.trim());
        await user.reload();
        final updateuser = credential.user;

        await addUser(
          UserObj(
            uid: updateuser!.uid,
            email: updateuser.email,
            nickname: updateuser.displayName,
          ),
          context.mounted ? context : null,
        );
      }
      return credential;
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.toString())));
      }
      return Future.error(error);
    }
  }

  Future addUser(UserObj user, BuildContext? context) async {
    try {
      await _users.add(user.toMap());
    } on FirebaseException catch (error, stack) {
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.code)));
      }
      return Future.error(error, stack);
    }
  }

  Future setEmail(UserObj user, BuildContext? context) async {
    try {
      await _users.doc(user.uid).update({'email': user.email});
    } catch (error) {
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.toString())));
      }
      return Future.error(error);
    }
  }

  Future setNickName(UserObj user, BuildContext? context) async {
    try {
      await _users.doc(user.uid).update({'nickname': user.nickname});
    } on FirebaseException catch (error, stack) {
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.code)));
      }
      return Future.error(error, stack);
    }
  }

  Future<VoidCallback?> logOut(BuildContext context) async {
    try {
      await FirebaseAuth.instance.signOut();
      if (!context.mounted) return null;
      Navigator.push(
        context,
        MaterialPageRoute<void>(builder: (context) => LoginPage()),
      );
      return null;
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.toString())));
      }
      return Future.error(error);
    }
  }
}
