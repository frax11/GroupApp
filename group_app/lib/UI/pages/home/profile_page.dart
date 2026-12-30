import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:group_app/l10n/app_localizations.dart';
import 'package:group_app/model/objects/user_obj.dart';
import 'package:group_app/model/support/util/string_validation.dart';
import 'package:group_app/services/user_service.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _nicknameController = TextEditingController();
  final _emailController = TextEditingController();
  final _userService = UserService();

  bool _loading = true;
  bool _saving = false;
  String? _initialEmail;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  @override
  void dispose() {
    _nicknameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _loadProfile() async {
    final authUser = FirebaseAuth.instance.currentUser;
    if (authUser == null) {
      if (mounted) setState(() => _loading = false);
      return;
    }

    String nickname = authUser.displayName ?? '';
    String email = authUser.email ?? '';

    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(authUser.uid)
          .get();
      final data = doc.data();
      if (data != null) {
        nickname = (data['nickname'] as String?)?.trim().isNotEmpty == true
            ? (data['nickname'] as String).trim()
            : nickname;
        email = (data['email'] as String?)?.trim().isNotEmpty == true
            ? (data['email'] as String).trim()
            : email;
      }
    } catch (_) {
    }

    if (!mounted) return;
    _nicknameController.text = nickname;
    _emailController.text = email;
    _initialEmail = email;
    setState(() => _loading = false);
  }

  Future<void> _saveProfile() async {
    final l10n = AppLocalizations.of(context);
    if (!_formKey.currentState!.validate()) return;

    final authUser = FirebaseAuth.instance.currentUser;
    if (authUser == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.notAuthenticated)),
      );
      return;
    }

    final newNickname = _nicknameController.text.trim();
    final newEmail = _emailController.text.trim();

    setState(() => _saving = true);
    try {
      await authUser.updateDisplayName(newNickname);
      await _userService.setNickName(
        UserObj(
          uid: authUser.uid,
          email: newEmail,
          nickname: newNickname,
        ),

      );

      if (_initialEmail != null &&
          newEmail != _initialEmail &&
          newEmail.isValidEmail) {
        await authUser.verifyBeforeUpdateEmail(newEmail);
        await _userService.setEmail(
          UserObj(
            uid: authUser.uid,
            email: newEmail,
            nickname: newNickname,
          ),
        );
        if (!mounted) return;
        _initialEmail = newEmail;
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.submit)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$e')),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final authUser = FirebaseAuth.instance.currentUser;

    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (authUser == null) {
      return Center(child: Text(l10n.notAuthenticated));
    }

    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                    child: Icon(
                      Icons.person_rounded,
                      size: 30,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _nicknameController.text.trim().isEmpty
                              ? l10n.nickname
                              : _nicknameController.text.trim(),
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _emailController.text.trim(),
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _nicknameController,
            decoration: InputDecoration(
              labelText: l10n.nickname,
              prefixIcon: const Icon(Icons.badge_outlined),
            ),
            onChanged: (_) => setState(() {}),
            validator: (v) =>
            (v == null || v.trim().isEmpty) ? l10n.requiredFieldError : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              labelText: l10n.email,
              prefixIcon: const Icon(Icons.email_outlined),
            ),
            onChanged: (_) => setState(() {}),
            validator: (v) {
              final value = (v ?? '').trim();
              if (value.isEmpty) return l10n.requiredFieldError;
              if (!value.contains('@') || !value.contains('.')) {
                return l10n.logInError;
              }
              return null;
            },
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _saving ? null : _saveProfile,
            icon: _saving
                ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
                : const Icon(Icons.save_outlined),
            label: Text(l10n.submit),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _saving ? null : () => _userService.logOut(),
            icon: const Icon(Icons.logout_rounded),
            label: Text(l10n.login),
          ),
        ],
      ),
    );
  }
}