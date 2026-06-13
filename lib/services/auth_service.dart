import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  Future<String> signUp(
      String username,
      String email,
      String password) async {
    try {
      UserCredential userCredential =
          await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await firestore
          .collection('users')
          .doc(userCredential.user!.uid)
          .set({
        'uid': userCredential.user!.uid,
        'username': username,
        'email': email,
        'profilePic': '',
        'postCount': 0,
      });

      return "success";
    } catch (e) {
      return e.toString();
    }
  }

  Future<String> login(
      String email,
      String password) async {
    try {
      await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return "success";
    } catch (e) {
      return e.toString();
    }
  }

  Future<void> logout() async {
    await auth.signOut();
  }
}