import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:group_app/UI/pages/auth/login_page.dart';
import 'package:group_app/UI/pages/home/home_page.dart';
import 'package:group_app/UI/widgets/appbar_widget.dart';
import 'package:group_app/UI/widgets/drawer_widget.dart';
import 'package:group_app/l10n/app_localizations.dart';
import 'package:group_app/model/support/util/string_validation.dart';
import 'package:group_app/services/auth_service.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final AuthService _auth = AuthService();
  final _formGlobalKey = GlobalKey<FormState>();
  String? email;
  String? password;
  String? name;
  String? surname;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(title: "Login"),
      drawer: DrawerWidget(),
      body: SingleChildScrollView(
        child: Form(
          key: _formGlobalKey,
          child: Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                //name
                TextFormField(
                  keyboardType: TextInputType.name,
                  maxLength: 30,
                  decoration: InputDecoration(
                    label: Text(AppLocalizations.of(context)!.name),
                  ),
                  validator: (name) {
                    if (name == null || !name.trim().isValidName) {
                      return AppLocalizations.of(context)!.logInError;
                    }
                    this.name = name;
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                //surname
                TextFormField(
                  keyboardType: TextInputType.name,
                  maxLength: 30,
                  decoration: InputDecoration(
                    label: Text(AppLocalizations.of(context)!.surname),
                  ),
                  validator: (surname) {
                    if (surname == null || !surname.trim().isValidSurname) {
                      return AppLocalizations.of(context)!.logInError;
                    }
                    this.surname = surname;
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                //email
                TextFormField(
                  keyboardType: TextInputType.emailAddress,
                  maxLength: 30,
                  decoration: InputDecoration(
                    label: Text(AppLocalizations.of(context)!.email),
                  ),
                  validator: (email) {
                    if (email == null || !email.isValidEmail) {
                      return AppLocalizations.of(context)!.logInError;
                    }
                    this.email = email;
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                //password
                TextFormField(
                  keyboardType: TextInputType.visiblePassword,
                  obscureText: true,
                  maxLength: 8,
                  decoration: InputDecoration(
                    label: Text(AppLocalizations.of(context)!.password),
                  ),
                  validator: (password) {
                    if (password == null || !password.isWeakPassword) {
                      return AppLocalizations.of(context)!.logInError;
                    }
                    this.password = password;
                    return null;
                  },
                ),
                Text(
                  AppLocalizations.of(context)!.pswSuggestion,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: Colors.grey[700]),
                ),
                const SizedBox(height: 20),
                //submit
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    if (!_formGlobalKey.currentState!.validate()) {
                      return;
                    }
                    await _auth.register();
                    _formGlobalKey.currentState!.reset();
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(builder: (context) => HomePage()),
                    );
                  },
                  child: Text(AppLocalizations.of(context)!.submit),
                ),
                InkWell(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPage()),
                    );
                  },
                  child: Text(
                    AppLocalizations.of(context)!.haveAccount,
                    style: TextStyle(color: Colors.blueAccent),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
