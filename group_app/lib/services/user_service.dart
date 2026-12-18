import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:group_app/UI/pages/auth/login_page.dart';
import 'package:group_app/UI/pages/home/home_page.dart';
import 'package:group_app/model/objects/user_obj.dart';

class UserService {
  UserObj? _userFromDB(User? userData) {
    if (userData == null) {
      return null;
    }
    return UserObj(uid: userData.uid);
  }

  Stream<UserObj?> get user {
    return FirebaseAuth.instance.authStateChanges().map(
      (userData) => _userFromDB(userData),
    );
  }

  Future signIn(String email, String password, BuildContext context) async {
    try {
      return await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.toString())));
      }
      return Future.error(error);
    }
  }

  Future sendResetPassword(String email, BuildContext context) async {
    try {
      return await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.toString())));
      }
      return Future.error(error);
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
          context,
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

  Future resetPassword(
    String code,
    String newPassword,
    BuildContext context,
  ) async {
    try {
      return await FirebaseAuth.instance.confirmPasswordReset(
        code: code,
        newPassword: newPassword,
      );
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.toString())));
      }
      return Future.error(error);
    }
  }

  Future addUser(UserObj user, BuildContext context) async {
    try {
      FirebaseFirestore.instance.collection("users").add(user.toMap());
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.toString())));
      }
      return Future.error(error);
    }
  }

  Future setEmail(UserObj user, BuildContext context) async {
    try {
      FirebaseFirestore.instance.collection("user").doc(user.uid).update({
        'email': user.email,
      });
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.toString())));
      }
      return Future.error(error);
    }
  }

  Future setNickName(UserObj user, BuildContext context) async {
    try {
      FirebaseFirestore.instance.collection("user").doc(user.uid).update({
        'nickname': user.nickname,
      });
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.toString())));
      }
      return Future.error(error);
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
