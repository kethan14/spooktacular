import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  final AudioPlayer _bgmPlayer = AudioPlayer(); // background music
  final AudioPlayer _fxPlayer = AudioPlayer(); // sound effects
  final Random _random = Random();

  int score = 0;
  int timeLeft = 20;
  int itemCount = 6;
  bool gameOver = false;

  late List<Offset> positions;
  late int correctIndex;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startGame();
  }

  Future<void> _startGame() async {
    correctIndex = _random.nextInt(itemCount);
    positions = List.generate(itemCount, (_) => _randomPosition());

    // start looping BGM
    await _bgmPlayer.setReleaseMode(ReleaseMode.loop);
    await _bgmPlayer.setVolume(1.0);
    await _bgmPlayer.play(AssetSource('sounds/bg_music.mp3'));

    _startTimer();
    _moveItemsPeriodically();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (timeLeft <= 0) {
        _endGame(false);
      } else {
        setState(() {
          timeLeft--;
          if (timeLeft == 15 || timeLeft == 10) {
            itemCount += 2;
            positions = List.generate(itemCount, (_) => _randomPosition());
          }
        });
      }
    });
  }

  void _moveItemsPeriodically() {
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted || gameOver) return;
      setState(() {
        positions = List.generate(itemCount, (_) => _randomPosition());
      });
      _moveItemsPeriodically();
    });
  }

  Offset _randomPosition() {
    double x = _random.nextDouble() * 300;
    double y = _random.nextDouble() * 500;
    return Offset(x, y);
  }

  Future<void> _onItemTap(int index) async {
    if (gameOver) return;

    if (index == correctIndex) {
      score += 10;
      await _fxPlayer.stop();
      await _fxPlayer.play(AssetSource('sounds/win_sound.mp3'));

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('🎉 Correct! +10 | Score: $score'),
          backgroundColor: Colors.green,
          duration: const Duration(milliseconds: 800),
        ),
      );

      if (score >= 50) {
        // show win message before ending
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('🏆 You reached 50 points! You win!'),
            backgroundColor: Colors.orange,
            duration: Duration(seconds: 2),
          ),
        );
        await Future.delayed(const Duration(seconds: 2));
        _endGame(true);
      } else {
        setState(() {
          correctIndex = _random.nextInt(itemCount);
          positions = List.generate(itemCount, (_) => _randomPosition());
        });
      }
    } else {
      score = max(0, score - 5);
      await _fxPlayer.stop();
      await _fxPlayer.play(AssetSource('sounds/trap_sound.mp3'));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('💀 Wrong! -5 | Score: $score'),
          backgroundColor: Colors.red,
          duration: const Duration(milliseconds: 800),
        ),
      );
    }
  }

  Future<void> _endGame(bool didWin) async {
    if (gameOver) return;
    gameOver = true;
    _timer?.cancel();

    // fade out bgm
    for (double v = 1.0; v >= 0.1; v -= 0.2) {
      await _bgmPlayer.setVolume(v);
      await Future.delayed(const Duration(milliseconds: 100));
    }
    await _bgmPlayer.stop();

    if (!mounted) return;
    Navigator.pushNamed(context, '/ending', arguments: {
      'didWin': didWin,
      'score': score,
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _bgmPlayer.dispose();
    _fxPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Timer
          Positioned(
            top: 40,
            left: 20,
            child: Text(
              "⏳ $timeLeft s",
              style: const TextStyle(
                  color: Colors.orangeAccent,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            ),
          ),

          // Score
          Positioned(
            top: 40,
            right: 20,
            child: Text(
              "Score: $score",
              style: const TextStyle(
                  color: Colors.orangeAccent,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            ),
          ),

          // Target text
          Positioned(
            top: 70,
            left: 0,
            right: 0,
            child: const Center(
              child: Text(
                "🎯 Target: 50 pts",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),

          // Progress bar
          Positioned(
            top: 95,
            left: 40,
            right: 40,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: (score / 50).clamp(0.0, 1.0),
                backgroundColor: Colors.white12,
                color: score < 25
                    ? Colors.redAccent
                    : (score < 40 ? Colors.orangeAccent : Colors.greenAccent),
                minHeight: 10,
              ),
            ),
          ),

          // Title
          const Positioned(
            top: 120,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                "Find the 🎃 Pumpkin!",
                style: TextStyle(
                  color: Colors.orangeAccent,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),

          // Moving spooky items
          ...List.generate(itemCount, (index) {
            final pos = positions[index];
            final asset = index == correctIndex
                ? 'assets/images/pumpkin.png'
                : index.isEven
                    ? 'assets/images/ghost.png'
                    : 'assets/images/bat.png';

            return AnimatedPositioned(
              duration: const Duration(seconds: 2),
              curve: Curves.easeInOut,
              left: pos.dx,
              top: pos.dy,
              onEnd: () {
                if (!mounted) return;
                setState(() => positions[index] = _randomPosition());
              },
              child: GestureDetector(
                onTap: () => _onItemTap(index),
                child: Image.asset(asset, width: 60, height: 60),
              ),
            );
          }),
        ],
      ),
    );
  }
}
