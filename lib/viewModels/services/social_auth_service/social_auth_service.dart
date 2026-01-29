import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

String accessToken = "";
String signInMethod = "";

class SocialAuthService {
  //Google Sign-In
  Future signInWithGoogle() async {
    try {
      await GoogleSignIn().signOut();
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        return null;
      }

      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      signInMethod = "google";

      // Create a new credential
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      accessToken = credential.idToken!;
      log(accessToken.toString(), name: "ID-Token");
      // Once signed in, return the UserCredential
      final UserCredential userCredential = await FirebaseAuth.instance.signInWithCredential(credential);

      return userCredential.user;
    } on FirebaseAuthException catch (error) {
      throw error.message.toString();
    } catch (e) {
      throw e.toString();
    }
  }

  static Future<void> googleSignOut() async {
    try {
      final FirebaseAuth auth = FirebaseAuth.instance;
      await auth.signOut();
      await GoogleSignIn().signOut();
    } catch (e) {
      throw e.toString();
    }
  }

  //Apple Login
  Future signInWithApple() async {
    final rawNonce = generateNonce();
    try {
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      final oauthCredential = OAuthProvider("apple.com").credential(
        idToken: appleCredential.identityToken,
        rawNonce: rawNonce,
        accessToken: appleCredential.authorizationCode,
      );
      signInMethod = 'apple';
      UserCredential userCredential = await FirebaseAuth.instance.signInWithCredential(oauthCredential);
      User? user = userCredential.user;
      accessToken = appleCredential.identityToken.toString();
      return user;
    } on FirebaseAuthException catch (error) {
      throw error.message.toString();
    } catch (e) {
      throw e.toString();
    }
  }
}
