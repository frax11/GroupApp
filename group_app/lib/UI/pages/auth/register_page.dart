import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:group_app/UI/pages/auth/login_page.dart';
import 'package:group_app/UI/widgets/appbar_widget.dart';
import 'package:group_app/UI/widgets/drawer_widget.dart';
import 'package:group_app/l10n/app_localizations.dart';
import 'package:group_app/model/support/util/string_validation.dart';
import 'package:group_app/services/user_service.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final UserService _auth = UserService();
  final _formGlobalKey = GlobalKey<FormState>();
  String email = "";
  String password = "";
  String nickname = "";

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
                    label: Text(AppLocalizations.of(context)!.nickname),
                  ),
                  validator: (nickname) {
                    if (nickname == null || !nickname.trim().isValidName) {
                      return AppLocalizations.of(context)!.logInError;
                    }
                    this.nickname = nickname;
                    return null;
                  },
                ),
                const SizedBox(height: 20),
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
                    setState(() {});
                    _formGlobalKey.currentState!.reset();
                    await _auth
                        .register(email, password, nickname, context)
                        .then((value) {
                          if (!context.mounted) {
                            return;
                          }
                          Navigator.push(
                            context,
                            MaterialPageRoute<void>(
                              builder: (context) => LoginPage(),
                            ),
                          );
                        });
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
