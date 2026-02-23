import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: scratchPotAppBar(actions: [Padding(padding: const EdgeInsets.only(right: 16), child: GoldButton(label: 'Connect Wallet', onTap: () => Navigator.pushNamed(context, '/connect-wallet')))]),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const EyebrowBadge('Crypto Scratch Cards'),
            const SizedBox(height: 18),
            const Text('Scratch.', style: TextStyle(fontSize: 56, fontWeight: FontWeight.w700)),
            const Text('Win.', style: TextStyle(fontSize: 56, fontWeight: FontWeight.w700, color: AppColors.gold)),
            const Text('Withdraw.', style: TextStyle(fontSize: 56, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            const Text('Deposit stablecoins into a shared pot, scratch your card, and withdraw instantly.'),
            const SizedBox(height: 20),
            Row(children: [GoldButton(label: 'Connect Wallet', onTap: () => Navigator.pushNamed(context, '/connect-wallet')), const SizedBox(width: 10), OutlineButton2(label: 'View Games', onTap: () => Navigator.pushNamed(context, '/lobby'))]),
          ],
        ),
      ),
    );
  }
}
