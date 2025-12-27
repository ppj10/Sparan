
import 'package:firebase_auth/firebase_auth.dart';
import 'package:sparan/app/data/models/userModel.dart';

class AuthResponse {
  String? response;
  String? error;
  AuthResponse({
    this.response,
    this.error,
  });
}

class AuthService {
  FirebaseAuth _auth = FirebaseAuth.instance;

  //TODO: login user from firebase user
  Future<AuthResponse> signIn(String email, String password) async {
    UserCredential? user;

    try {
      user = await _auth.signInWithEmailAndPassword(
          email: email, password: password);

      return AuthResponse(response: user.user!.uid, error: null);
    } on FirebaseAuthException catch (ex) {
      return AuthResponse(response: null, error: ex.message);
    }
  }

  forgetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  //TODO: register user from firebase user
  Future<SparanUser?> signUp(String email, String password) async {}

  //TODO: get current user from firebase user
  Future<SparanUser?> getCurrentUser() async {}

  //TODO: sign out user from firebase user
  Future<void> signOut() async {
    return _auth.signOut();
  }
}
