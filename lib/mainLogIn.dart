import 'package:flutter/material.dart';
import 'package:my_first_app/auth/auth_gate.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://kwkyxcqcrxhlhrewrwny.supabase.co',
    anonKey: 'sb_publishable_trCdih8R6gWBS2KJKxLYbQ_llQduYrH',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      // theme: ThemeData.dark(),
      home: AuthGate(),
    );
  }
}
