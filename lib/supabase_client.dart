import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseManager {
  static late SupabaseClient supabase;
  static const String supabaseUrl = 'https://cdkyfsnhkxwdoyfujjde.supabase.co';
  static const String supabaseAnonKey = 'sb_publishable_CvDf3EhjyaZnX8156p1Bgg_6BjHQrVz';

  static Future<void> init() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
     supabase = Supabase.instance.client;
  }


  static Future<void> testConnection() async {
    final response = await supabase.from('users').select().limit(1);

    print("TEST SUPABASE: $response");
  }

  static SupabaseClient get client => Supabase.instance.client;
}
