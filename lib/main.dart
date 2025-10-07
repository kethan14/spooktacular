import 'package:flutter/material.dart';
import 'pages/intro_page.dart';
import 'pages/game_page.dart';
import 'pages/ending_page.dart';
import 'theme/spooktacular_theme.dart';

void main() {
  runApp(const SpooktacularApp());
}

class SpooktacularApp extends StatelessWidget {
  const SpooktacularApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Spooktacular Storybook',
      debugShowCheckedModeBanner: false,
      theme: spooktacularTheme,
      // Named routes + arguments (EndingPage reads args from ModalRoute)
      initialRoute: '/',
      routes: {
        '/': (context) => const IntroPage(),
        '/game': (context) => const GamePage(),
        '/ending': (context) => const EndingPage(),
      },
    );
  }
}
