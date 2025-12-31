import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;

Future<bool> signUpUser(String email, String password) async {
  try {
    final response = await supabase.auth.signUp(
      email: email,
      password: password,
    );

    return response.user != null;
  } catch (e) {
    throw e.toString();
  }
}

Future<bool> signinUser(String email, String password) async {
  try {
    final response = await supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );

    if (response.session != null) {
      return true;
    } else {
      return false;
    }
  } catch (e) {
    return false;
  }
}

// Future<void> signOutUser() async {
//   await supabase.auth.signOut();
// }

// Future<void> resetPassword(String email) async {
//   await supabase.auth.resetPasswordForEmail(email);
// }

// bool isLoggedIn() {
//   return supabase.auth.currentSession != null;
// }