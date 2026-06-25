import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/config/supabase_config.dart';
import 'front_app_2.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (!SupabaseConfig.isConfigured) {
    debugPrint(
      'Supabase anon key is not set. '
      'Update lib/core/config/supabase_config.dart or pass '
      '--dart-define=SUPABASE_ANON_KEY=your_key',
    );
  }

  await Supabase.initialize(
    url: SupabaseConfig.url,
    anonKey: SupabaseConfig.anonKey,
  );

  runApp(const PhishingGuardApp());
}
