import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mytravaly/services/api_service.dart';
import 'package:mytravaly/store/access_token_service.dart';

class AuthProvider with ChangeNotifier {
  final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email', 'profile']);

  GoogleSignInAccount? _user;
  GoogleSignInAccount? get user => _user;

  Future<void> signInWithGoogle() async {
    try {
      final account = await _googleSignIn.signIn();
      if (account == null) {
        debugPrint('⚠️ Google Sign-In aborted by user');
        return;
      } else {
        String? token = await ApiService.getToken();
        if (token != null) {
          AccessToken.setValue(token);
        }
      }
      _user = account;
      notifyListeners();
    } catch (error) {
      debugPrint('⚠️ Google Sign-In Error: $error');
    }
  }

  /// ✅ Silent login (auto-login if user already signed in)
  Future<void> checkSignInStatus() async {
    try {
      _user = _googleSignIn.currentUser ?? await _googleSignIn.signInSilently();
      if (_user != null) {
        notifyListeners();
      }
    } catch (error) {
      debugPrint("Check Sign-In Status Error: $error");
    }
  }

  /// ✅ Sign out from Google
  Future<void> signOut() async {
    try {
      AccessToken.clearData();
      await _googleSignIn.signOut();
      _user = null;
      notifyListeners();
    } catch (error) {
      debugPrint("Google Sign-Out Error: $error");
    }
  }


  Future<String?>? getToken()async{
    await checkSignInStatus();
    return await AccessToken.getValue();
  }
}
