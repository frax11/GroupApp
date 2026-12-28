import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:group_app/UI/pages/auth/login_page.dart';
import 'package:group_app/UI/pages/auth/register_page.dart';
import 'package:group_app/UI/pages/home/home_page.dart';
import 'package:group_app/UI/pages/home/main_shell.dart';

class Authentication extends StatefulWidget {
  const Authentication({super.key});

  @override
  State<Authentication> createState() => _AuthenticationState();
}

class _AuthenticationState extends State<Authentication> {
  final _authStream = FirebaseAuth.instance.authStateChanges();
  final _users = FirebaseFirestore.instance.collection('users');

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: _authStream,
      builder: (context, authSnapshot) {
        if (authSnapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (authSnapshot.hasError) {
          return const Scaffold(
            body: Center(child: Text('Errore di autenticazione')),
          );
        }

        final user = authSnapshot.data;
        if (user == null) {
          return const LoginPage();
        }

        return StreamBuilder<DocumentSnapshot<Map<String,dynamic>>>(
        key: ValueKey(user.uid),
        stream: _users.doc(user.uid).snapshots(),
        builder: (context, profileSnapshot) {
          if (profileSnapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (profileSnapshot.hasError) {
            return const Scaffold(
              body: Center(child: Text('Errore lettura profilo')),
            );
          }

          final doc = profileSnapshot.data;
          final nickname = (doc?.data()?['nickname'] as String?)?.trim();
          final hasProfile =
              doc != null &&
                  doc.exists &&
                  nickname != null &&
                  nickname.isNotEmpty;

          return hasProfile ? const MainShell() : const RegisterPage();
        },
        );
      },
    );
  }
}