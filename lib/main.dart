import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'login_screen.dart'; // Tera naya premium login screen

void main() async {
  // Flutter engine ko initialize karne ke liye
  WidgetsFlutterBinding.ensureInitialized();


  await Supabase.initialize(
    url: 'https://nhuraryshsadgxxmnmkm.supabase.co',
    anonKey: 'sb_publishable_V3PntINi6BXUXwW_Ai62zA_eu6ortJl',
  );

  runApp(const YourTherapistApp());
}

class YourTherapistApp extends StatelessWidget {
  const YourTherapistApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Your Therapist',
      debugShowCheckedModeBanner: false, // Upar ka 'Debug' banner hatane ke liye
      theme: ThemeData(
        // Tera primary theme color (Teal/Cyan)
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5ABCB9)),
        useMaterial3: true,
      ),
      // App khulte hi ab sabse pehle Login Screen aayega!
      home: const LoginScreen(), 
    );
  }
}