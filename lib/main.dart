import 'package:flutter/material.dart';
import 'package:pamana_quezon/splash_screen.dart';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:email_otp/email_otp.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Supabase
  await Supabase.initialize(
    url: 'https://ujdlgxprgystioduwwgl.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InVqZGxneHByZ3lzdGlvZHV3d2dsIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTU5OTIzNTEsImV4cCI6MjA3MTU2ODM1MX0.-yrX1L8yI9l4kP3U0eypXGaxOA-arW-PEu-GtbB6hbw',
  );

  // Configure Email OTP
  EmailOTP.config(
    appName: 'PAMANA QUEZON',
    otpType: OTPType.numeric,
    otpLength: 6,
    emailTheme: EmailTheme.v5,
  );

  // Configure SMTP for Gmail
  EmailOTP.setSMTP(
    host: 'smtp.gmail.com',
    emailPort: EmailPort.port587,
    secureType: SecureType.tls,
    username: 'capstoneprojects4client@gmail.com',
    password: 'fyzwcmqiujlogcio',
  );

  EmailOTP.setTemplate(
    template: '''
    <div style="background-color: #f4f4f4; padding: 20px; font-family: Arial, sans-serif;">
      <div style="background-color: #fff; padding: 20px; border-radius: 10px; box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);">
        <h1 style="color: #333;">{{appName}}</h1>
        <p style="color: #333;">Your OTP is <strong>{{otp}}</strong></p>
        <p style="color: #333;">This OTP is valid for 5 minutes.</p>
        <p style="color: #333;">Thank you for using our service.</p>
      </div>
    </div>
    ''',
  );

  runApp(const MainApp());
}

final supabase = Supabase.instance.client;

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}
