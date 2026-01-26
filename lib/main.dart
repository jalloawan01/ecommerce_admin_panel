import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart'; 
import 'src/config/app_config.dart';

Future<void> main() async {
  // Initialize Flutter bindings before async calls.
  WidgetsFlutterBinding.ensureInitialized();

  // Load environment variables from .env.
  await _loadEnv();

  final supabaseUrl = AppConfig.supabaseUrl;
  final supabaseAnonKey = AppConfig.supabaseAnonKey;

  // Validate configuration early.
  if (supabaseUrl.isEmpty || supabaseAnonKey.isEmpty) {
    runApp(
      const _BootstrapErrorApp(
        message: 'Supabase configuration is missing.\n'
            'Please check your .env file or AppConfig.',
      ),
    );
    return;
  }

  // Initialize Supabase.
  try {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
  } catch (e) {
    debugPrint('Supabase Initialization Error: $e');
  }

  // Start the app.
  // Providers are registered in AdminApp.
  runApp(const AdminApp());
}

/// Loads the .env file safely
Future<void> _loadEnv() async {
  try {
    await dotenv.load(fileName: '.env');
  } catch (e) {
    debugPrint('dotenv not loaded: $e. Falling back to platform environment.');
  }
}

/// A simple error screen shown if the app fails to bootstrap (e.g., missing keys)
class _BootstrapErrorApp extends StatelessWidget {
  final String message;

  const _BootstrapErrorApp({required this.message});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, color: Colors.red, size: 60),
                const SizedBox(height: 16),
                Text(
                  'Bootstrap Error',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
                const SizedBox(height: 8),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
