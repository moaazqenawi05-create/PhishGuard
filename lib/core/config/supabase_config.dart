/// Supabase project credentials and helpers.
abstract final class SupabaseConfig {
  static const String supabaseUrl =
      'https://gxbsxkngbjsaevwgjpim.supabase.co';

  /// Publishable (anon) key from Supabase Dashboard → Project Settings → API.
  static const String supabaseAnonKey =
      'sb_publishable_PhrGzmLhMVZYEnM19ffMbw_1h8UniQk';

  /// Override at build time: `--dart-define=SUPABASE_ANON_KEY=...`
  static const String _anonKeyFromEnv = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
  );

  static String get anonKey =>
      _anonKeyFromEnv.isNotEmpty ? _anonKeyFromEnv : supabaseAnonKey;

  static String get url => supabaseUrl;

  static bool get isConfigured => anonKey.isNotEmpty;
}
