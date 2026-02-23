import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class GoldButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool fullWidth;

  const GoldButton({super.key, required this.label, this.onTap, this.fullWidth = false});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: fullWidth ? double.infinity : null,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.gold,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
        child: Text(label),
      ),
    );
  }
}

class OutlineButton2 extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;

  const OutlineButton2({super.key, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(onPressed: onTap, child: Text(label));
  }
}

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const AppCard({super.key, required this.child, this.padding = const EdgeInsets.all(20)});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: child,
    );
  }
}

class SectionLabel extends StatelessWidget {
  final String text;
  const SectionLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) => Text(text.toUpperCase(), style: const TextStyle(fontSize: 11, color: AppColors.muted));
}

class EyebrowBadge extends StatelessWidget {
  final String text;
  const EyebrowBadge(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(color: AppColors.goldGlow, borderRadius: BorderRadius.circular(100)),
      child: Text(text.toUpperCase(), style: const TextStyle(fontSize: 11, color: AppColors.gold, fontWeight: FontWeight.w700)),
    );
  }
}

class StatusBadge extends StatelessWidget {
  final String label;
  final Color color;
  final Color bg;

  const StatusBadge({super.key, required this.label, required this.color, required this.bg});

  factory StatusBadge.open() => const StatusBadge(label: 'Open', color: AppColors.successGreen, bg: Color(0xFFE8F5E9));
  factory StatusBadge.full() => const StatusBadge(label: 'Full', color: Color(0xFFE65100), bg: Color(0xFFFFF3E0));
  factory StatusBadge.win() => const StatusBadge(label: 'Won', color: AppColors.successGreen, bg: Color(0xFFE8F5E9));
  factory StatusBadge.loss() => const StatusBadge(label: 'Lost', color: AppColors.errorRed, bg: Color(0xFFFFEBEE));

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
      child: Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: color)),
    );
  }
}

AppBar scratchPotAppBar({List<Widget>? actions}) {
  return AppBar(
    title: const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Scratch', style: TextStyle(color: AppColors.dark, fontWeight: FontWeight.w700, fontSize: 28)),
        Text('Pot', style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.w700, fontSize: 28)),
      ],
    ),
    actions: actions,
  );
}
