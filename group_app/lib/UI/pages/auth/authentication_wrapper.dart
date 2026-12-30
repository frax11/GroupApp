import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:group_app/UI/pages/auth/login_page.dart';
import 'package:group_app/UI/pages/home/main_shell.dart';
import 'package:group_app/l10n/app_localizations.dart';

class AuthenticationWrapper extends StatefulWidget {
  const AuthenticationWrapper({super.key});

  @override
  State<AuthenticationWrapper> createState() => _AuthenticationWrapperState();
}

class _AuthenticationWrapperState extends State<AuthenticationWrapper> {
  final _authStream = FirebaseAuth.instance.authStateChanges();
  final _users = FirebaseFirestore.instance.collection('users');

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return StreamBuilder<User?>(
      stream: _authStream,
      builder: (context, authSnapshot) {
        if (authSnapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (authSnapshot.hasError) {
          return Scaffold(
            body: Center(child: Text(l10n.loginError)),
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
            return Scaffold(
              body: Center(child: Text(l10n.loginError)),
            );
          }

          return const MainShell();
        },
        );
      },
    );
  }
}