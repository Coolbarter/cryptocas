import 'package:flutter/material.dart';

import '../models/history_model.dart';
import '../widgets/shared_widgets.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const items = [
      HistoryEntry(gameId: '#SP-4820', date: 'Feb 22, 2026', playerCount: 3, depositAmount: 100, amount: 192, isWin: true, token: 'USDT', txHash: '0xa3...f12d'),
      HistoryEntry(gameId: '#SP-4815', date: 'Feb 21, 2026', playerCount: 5, depositAmount: 50, amount: 0, isWin: false, token: 'USDT', txHash: '0xb7...c45a'),
    ];

    return Scaffold(
      appBar: scratchPotAppBar(),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const AppCard(child: Text('Games Played: 2 | Wins: 1 | Win Rate: 50%')),
          const SizedBox(height: 12),
          ...items.map((e) => AppCard(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${e.gameId} - ${e.date}'),
                    Text(e.isWin ? '+${e.amount.toStringAsFixed(0)} ${e.token}' : '-${e.depositAmount.toStringAsFixed(0)} ${e.token}'),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
