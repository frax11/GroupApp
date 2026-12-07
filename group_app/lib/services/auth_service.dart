import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:group_app/model/objects/user_obj.dart';

class AuthService {
  //create user
  UserObj? _userFromDB(User? userData) {
    if (userData == null) {
      return null;
    }
    return UserObj(uid: userData.uid);
  }

  //auth changes
  Stream<UserObj?> get user {
    return FirebaseAuth.instance.authStateChanges().map(_userFromDB);
  }

  //sign in
  Future singIn(String email, String password, BuildContext context) async {
    dynamic res = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password)
        .catchError((error) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text("Errore DB")));
        });
  }

  Future register() async {
    try {
      //UserCredential res = await _auth.createUserWithEmailAndPassword("1");
      //User user = res.user!;
      //return _userFromDB(user);
    } catch (error) {
      print(error.toString());
      return null;
    }
  }
}
