import 'package:supabase_flutter/supabase_flutter.dart';
import '../config/supabase_config.dart';

class AuthService {
  final SupabaseClient _client = SupabaseConfig.client;

  Future<void> signInWithOTP(String phoneNumber) async {
    return await _client.auth.signInWithOtp(
      phone: phoneNumber,
    );
  }

  Future<User?> getCurrentUser() async {
    return _client.auth.currentUser;
  }

  Future<void> signOut() async {
    await _client.auth.signOut();
  }
}
