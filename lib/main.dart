import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'theme/app_theme.dart';
import 'bloc/auth/auth_bloc.dart';
import 'bloc/voice/voice_bloc.dart';
import 'screens/auth/login_screen.dart';
import 'screens/onboarding/phone_verify_screen.dart';
import 'screens/onboarding/register_screen.dart';
import 'screens/onboarding/voice_enroll_screen.dart';
import 'screens/app/wallet_screen.dart';
import 'screens/app/transfer_screen.dart';
import 'screens/app/voice_auth_screen.dart';
import 'screens/app/verdict_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const VoiceGateApp());
}

class VoiceGateApp extends StatelessWidget {
  const VoiceGateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthBloc()),
        BlocProvider(create: (_) => VoiceBloc()),
      ],
      child: MaterialApp(
        title: 'VoiceGate',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: ThemeMode.system,
        initialRoute: '/login',
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case '/login':
              return MaterialPageRoute(builder: (_) => const LoginScreen());
            case '/phone-verify':
              return MaterialPageRoute(builder: (_) => const PhoneVerifyScreen());
            case '/register':
              final phone = settings.arguments as String? ?? '';
              return MaterialPageRoute(builder: (_) => RegisterScreen(phone: phone));
            case '/voice-enroll':
              return MaterialPageRoute(builder: (_) => const VoiceEnrollScreen());
            case '/wallet':
              final name = settings.arguments as String? ?? 'User';
              return MaterialPageRoute(builder: (_) => WalletScreen(name: name));
            case '/transfer':
              return MaterialPageRoute(builder: (_) => const TransferScreen());
            case '/voice-auth':
              return MaterialPageRoute(builder: (_) => const VoiceAuthScreen());
            case '/verdict':
              return MaterialPageRoute(builder: (_) => const VerdictScreen());
            default:
              return MaterialPageRoute(builder: (_) => const LoginScreen());
          }
        },
      ),
    );
  }
}
