import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class ScratchCardWidget extends StatelessWidget {
  final String gameId;
  final String revealedAmount;
  final bool hasScratched;
  final double scratchProgress;
  final Animation<double> glow;

  const ScratchCardWidget({super.key, required this.gameId, required this.revealedAmount, required this.hasScratched, required this.scratchProgress, required this.glow});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: glow,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            boxShadow: [BoxShadow(color: AppColors.gold.withValues(alpha: 0.15), blurRadius: 32, spreadRadius: 2)],
          ),
          child: child,
        );
      },
      child: Container(
        width: 280,
        height: 220,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), gradient: const LinearGradient(colors: [Color(0xFFF8F3E8), Color(0xFFEDE5CE)])),
        child: Stack(
          children: [
            Center(child: Text(revealedAmount, style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w700, color: AppColors.gold))),
            if (!hasScratched)
              Align(
                alignment: Alignment.centerRight,
                widthFactor: (1.0 - scratchProgress).clamp(0.0, 1.0),
                child: Container(color: AppColors.gold),
              ),
          ],
        ),
      ),
    );
  }
}
