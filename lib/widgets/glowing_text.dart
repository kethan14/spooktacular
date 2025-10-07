import 'package:flutter/material.dart';

class GlowingText extends StatelessWidget {
  final String text;
  final double fontSize;
  const GlowingText({super.key, required this.text, this.fontSize = 30});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.bold,
        color: Colors.orangeAccent,
        shadows: [
          Shadow(blurRadius: 14, color: Colors.orange.withOpacity(.9)),
          Shadow(blurRadius: 28, color: Colors.orange.withOpacity(.4)),
        ],
      ),
    );
  }
}
