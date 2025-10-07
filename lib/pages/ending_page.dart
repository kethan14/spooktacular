import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class EndingPage extends StatefulWidget {
  const EndingPage({super.key});

  @override
  State<EndingPage> createState() => _EndingPageState();
}

class _EndingPageState extends State<EndingPage>
    with SingleTickerProviderStateMixin {
  final AudioPlayer _fx = AudioPlayer();
  final AudioPlayer _bgm = AudioPlayer();

  bool didWin = false;
  int score = 0;
  bool _loadedArgs = false;
  late final AnimationController _pop;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _pop = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 450));
    _scale = CurvedAnimation(parent: _pop, curve: Curves.elasticOut);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loadedArgs) return;
    final args = (ModalRoute.of(context)?.settings.arguments ?? {}) as Map;
    didWin = (args['didWin'] as bool?) ?? false;
    score = (args['score'] as int?) ?? 0;
    _playSounds();
    _pop.forward();
    _loadedArgs = true;
  }

  Future<void> _playSounds() async {
    // celebratory or ominous FX
    await _fx.play(
        AssetSource(didWin ? 'sounds/win_sound.mp3' : 'sounds/trap_sound.mp3'));
    // soft bgm on result screen (loops)
    await _bgm.setReleaseMode(ReleaseMode.loop);
    await _bgm.setVolume(0.6);
    await _bgm.play(AssetSource('sounds/bg_music.mp3'));
  }

  @override
  void dispose() {
    _fx.dispose();
    _bgm.dispose();
    _pop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final title = didWin ? "🎉 You Found It!" : "💀 Game Over";
    final color = didWin ? Colors.greenAccent : Colors.redAccent;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: ScaleTransition(
          scale: _scale,
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(.35),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: color.withOpacity(.6), width: 2),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: color,
                        fontSize: 32,
                        fontWeight: FontWeight.w800)),
                const SizedBox(height: 10),
                Text("Final Score: $score",
                    style:
                        const TextStyle(color: Colors.white70, fontSize: 18)),
                const SizedBox(height: 22),
                ElevatedButton(
                  onPressed: () =>
                      Navigator.popUntil(context, ModalRoute.withName('/')),
                  child: const Text("Play Again"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
