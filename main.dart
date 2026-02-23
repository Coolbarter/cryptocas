import 'package:flutter/material.dart';
import 'screens/connect_wallet_screen.dart';
import 'screens/game_screen.dart';
import 'screens/history_screen.dart';
import 'screens/landing_screen.dart';
import 'screens/lobby_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const ScratchPotApp());
}

class ScratchPotApp extends StatelessWidget {
  const ScratchPotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ScratchPot',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routes: {
        '/': (_) => const LandingScreen(),
        '/connect-wallet': (_) => const ConnectWalletScreen(),
        '/lobby': (_) => const LobbyScreen(),
        '/history': (_) => const HistoryScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/game' && settings.arguments is GameScreenArgs) {
          final args = settings.arguments! as GameScreenArgs;
          return MaterialPageRoute(builder: (_) => GameScreen(game: args.game));
        }
        return null;
      },
      initialRoute: '/',
    );
  }
}
