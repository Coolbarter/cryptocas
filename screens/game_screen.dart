import 'package:flutter/material.dart';

import '../models/game_model.dart';
import '../theme/app_theme.dart';
import '../widgets/scratch_card_widget.dart';
import '../widgets/shared_widgets.dart';

class GameScreenArgs {
  final GameModel game;
  GameScreenArgs({required this.game});
}

class GameScreen extends StatefulWidget {
  final GameModel game;
  const GameScreen({super.key, required this.game});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with TickerProviderStateMixin {
  late final AnimationController glowController;
  late final AnimationController revealController;
  bool hasScratched = false;
  double scratchProgress = 0;

  @override
  void initState() {
    super.initState();
    glowController = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
    revealController = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
  }

  @override
  void dispose() {
    glowController.dispose();
    revealController.dispose();
    super.dispose();
  }

  Future<void> scratchNow() async {
    if (hasScratched) return;
    for (double i = 0; i <= 1.0; i += 0.08) {
      await Future<void>.delayed(const Duration(milliseconds: 50));
      if (!mounted) return;
      setState(() => scratchProgress = i);
    }
    setState(() => hasScratched = true);
    revealController.forward();
  }

  @override
  Widget build(BuildContext context) {
    final netPrize = widget.game.potAmount * 0.97;

    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(backgroundColor: AppColors.darkBg, iconTheme: const IconThemeData(color: Colors.white)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text('TOTAL POT', style: TextStyle(color: Colors.white70, letterSpacing: 2)),
            Text('${widget.game.potAmount.toStringAsFixed(0)} ${widget.game.token}', style: const TextStyle(fontSize: 52, color: AppColors.gold, fontWeight: FontWeight.w700)),
            const SizedBox(height: 18),
            ScratchCardWidget(gameId: widget.game.id, revealedAmount: '142 ${widget.game.token}', hasScratched: hasScratched, scratchProgress: scratchProgress, glow: glowController),
            const SizedBox(height: 18),
            GoldButton(label: 'Scratch Now', fullWidth: true, onTap: scratchNow),
            const SizedBox(height: 16),
            FadeTransition(
              opacity: revealController,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.9, end: 1).animate(revealController),
                child: hasScratched
                    ? Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(color: const Color(0xFF1E3A1E), borderRadius: BorderRadius.circular(12)),
                        child: const Text('Result revealed. You won 142 USDT.', style: TextStyle(color: Color(0xFF7FE58C))),
                      )
                    : const SizedBox.shrink(),
              ),
            ),
            const SizedBox(height: 16),
            AppCard(
              child: Column(
                children: [
                  _row('Pot total', '${widget.game.potAmount.toStringAsFixed(0)} ${widget.game.token}'),
                  _row('Platform fee (3%)', '${(widget.game.potAmount * 0.03).toStringAsFixed(2)} ${widget.game.token}'),
                  _row('Net prize pool', '${netPrize.toStringAsFixed(2)} ${widget.game.token}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(label), Text(value)]),
    );
  }
}
