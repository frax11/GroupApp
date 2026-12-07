import 'package:flutter/material.dart';
import 'package:group_app/UI/pages/auth/login_page.dart';
import 'package:group_app/UI/pages/auth/register_page.dart';

class Authenication extends StatefulWidget {
  const Authenication({super.key});

  @override
  State<Authenication> createState() => _AuthenicationState();
}

class _AuthenicationState extends State<Authenication> {
  @override
  Widget build(BuildContext context) {
    return RegisterPage();
  }
}
