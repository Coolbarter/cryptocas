import 'package:flutter/material.dart';

import '../widgets/shared_widgets.dart';

class ConnectWalletScreen extends StatelessWidget {
  const ConnectWalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: scratchPotAppBar(),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: AppCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.lock_outline, size: 44),
                const SizedBox(height: 12),
                const Text('Connect Your Wallet', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700)),
                const SizedBox(height: 18),
                _item(context, 'MetaMask'),
                _item(context, 'Coinbase Wallet'),
                _item(context, 'WalletConnect'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _item(BuildContext context, String name) {
    return ListTile(
      title: Text(name),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.pushReplacementNamed(context, '/lobby'),
    );
  }
}
