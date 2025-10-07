import 'package:flutter/material.dart';
import '../widgets/spooky_button.dart';
import '../widgets/glowing_text.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const GlowingText(
                  text: "🎃 Spooktacular Storybook 🎃", fontSize: 34),
              const SizedBox(height: 22),
              const Text(
                "Find the hidden pumpkin before time runs out.\nBeware of spooky traps!",
                textAlign: TextAlign.center,
                style:
                    TextStyle(color: Colors.white70, fontSize: 18, height: 1.4),
              ),
              const SizedBox(height: 36),
              SpookyButton(
                text: "Enter If You Dare 👻",
                onPressed: () => Navigator.pushNamed(context, '/game'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
