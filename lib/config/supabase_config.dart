import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  static const String supabaseUrl = 'https://mwnxbjmebdojqevqqhyv.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im13bnhiam1lYmRvanFldnFxaHl2Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTc0MzQ1NzcsImV4cCI6MjA3MzAxMDU3N30.yCDAKgbciYn6YIQhnIFuNMGdkmQHU4o3ZOirIaaNRK8';

  static Future<void> init() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}

