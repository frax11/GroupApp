import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:group_app/UI/pages/auth/authentication_wrapper.dart';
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
  final _nicknameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _nicknameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formGlobalKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);
    try {
      await _auth.register(
        _emailController.text.trim(),
        _passwordController.text,
        _nicknameController.text.trim(),
      );
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(builder: (_) => const AuthenticationWrapper()),
      );
    } on FirebaseAuthException catch (e,stack) {
      debugPrint(e.code);
      debugPrintStack(stackTrace: stack);
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.code)));
    } catch (e,stack) {
      debugPrint(e.toString());
      debugPrintStack(stackTrace: stack);
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Error')));
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppbarWidget(title: l10n.registration),
      drawer: const DrawerWidget(),
      body: SingleChildScrollView(
        child: Form(
          key: _formGlobalKey,
          child: Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextFormField(
                  controller: _nicknameController,
                  keyboardType: TextInputType.name,
                  maxLength: 30,
                  decoration: InputDecoration(labelText: l10n.nickname),
                  validator: (value) {
                    final text = value?.trim() ?? '';
                    if (text.isEmpty || !text.isValidNickName) {
                      return l10n.logInError;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  maxLength: 30,
                  decoration: InputDecoration(labelText: l10n.email),
                  validator: (value) {
                    final text = value?.trim() ?? '';
                    if (text.isEmpty || !text.isValidEmail) {
                      return l10n.logInError;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _passwordController,
                  keyboardType: TextInputType.visiblePassword,
                  obscureText: true,
                  maxLength: 8,
                  decoration: InputDecoration(
                    labelText: l10n.password,
                    helperText: l10n.pswSuggestion,
                  ),
                  validator: (value) {
                    if (value == null || !value.isWeakPassword) {
                      return l10n.logInError;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _isSubmitting ? null : _submit,
                  child: _isSubmitting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(l10n.submit),
                ),
                const SizedBox(height: 12),
                InkWell(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute<void>(
                        builder: (_) => const LoginPage(),
                      ),
                    );
                  },
                  child: Text(
                    l10n.haveAccount,
                    style: const TextStyle(color: Colors.blueAccent),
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
