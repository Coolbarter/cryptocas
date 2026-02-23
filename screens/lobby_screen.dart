import 'package:flutter/material.dart';

import '../models/game_model.dart';
import '../widgets/shared_widgets.dart';
import 'game_screen.dart';

class LobbyScreen extends StatefulWidget {
  const LobbyScreen({super.key});

  @override
  State<LobbyScreen> createState() => _LobbyScreenState();
}

class _LobbyScreenState extends State<LobbyScreen> {
  final TextEditingController amountController = TextEditingController(text: '100');
  final TextEditingController maxPlayersController = TextEditingController(text: '5');
  String selectedToken = 'USDT';

  final List<GameModel> activeGames = const [
    GameModel(id: '#SP-4821', potAmount: 485, depositAmount: 100, playerCount: 5, token: 'USDT', isOpen: true),
    GameModel(id: '#SP-4820', potAmount: 150, depositAmount: 50, playerCount: 2, token: 'USDT', isOpen: true),
    GameModel(id: '#SP-4819', potAmount: 1000, depositAmount: 250, playerCount: 4, token: 'USDC', isOpen: false),
  ];

  @override
  void dispose() {
    amountController.dispose();
    maxPlayersController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: scratchPotAppBar(actions: const [Padding(padding: EdgeInsets.only(right: 16), child: Chip(label: Text('0x3f7a...9a2d')))]),
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            const TabBar(tabs: [Tab(text: 'Active Games'), Tab(text: 'Create Game')]),
            Expanded(
              child: TabBarView(
                children: [
                  ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: activeGames.length,
                    itemBuilder: (_, i) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _gameCard(context, activeGames[i]),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SectionLabel('Deposit Amount'),
                          TextField(controller: amountController),
                          const SizedBox(height: 10),
                          const SectionLabel('Token'),
                          Wrap(
                            spacing: 8,
                            children: ['USDT', 'USDC', 'DAI'].map((token) {
                              return ChoiceChip(
                                label: Text(token),
                                selected: selectedToken == token,
                                onSelected: (_) => setState(() => selectedToken = token),
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 10),
                          const SectionLabel('Max Players'),
                          TextField(controller: maxPlayersController),
                          const SizedBox(height: 16),
                          GoldButton(label: 'Create Game & Deposit', fullWidth: true, onTap: () {}),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.casino_outlined), label: 'Lobby'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
        ],
        onTap: (index) {
          if (index == 1) Navigator.pushNamed(context, '/history');
        },
      ),
    );
  }

  Widget _gameCard(BuildContext context, GameModel game) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(game.id), game.isOpen ? StatusBadge.open() : StatusBadge.full()]),
          const SizedBox(height: 8),
          Text('${game.potAmount.toStringAsFixed(0)} ${game.token}', style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w700)),
          const Text('Total Pot', style: TextStyle(fontSize: 12)),
          const SizedBox(height: 10),
          GoldButton(
            label: game.isOpen ? 'Join Game' : 'Game Full',
            fullWidth: true,
            onTap: game.isOpen ? () => Navigator.pushNamed(context, '/game', arguments: GameScreenArgs(game: game)) : null,
          )
        ],
      ),
    );
  }
}
