import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:group_app/UI/pages/auth/register_page.dart';
import 'package:group_app/UI/pages/home/home_page.dart';

class Authenication extends StatefulWidget {
  const Authenication({super.key});

  @override
  State<Authenication> createState() => _AuthenicationState();
}

class _AuthenicationState extends State<Authenication> {
  final Stream<User?> _auth = FirebaseAuth.instance.idTokenChanges();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: _auth,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasData) {
          return const HomePage();
        }
        return const RegisterPage();
      },
    );
  }
}
