import '../models/game_model.dart';

class ContractService {
  Future<List<GameModel>> getActiveGames() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return const [
      GameModel(id: '#SP-4821', potAmount: 485, depositAmount: 100, playerCount: 5, token: 'USDT', isOpen: true),
      GameModel(id: '#SP-4820', potAmount: 150, depositAmount: 50, playerCount: 2, token: 'USDT', isOpen: true),
      GameModel(id: '#SP-4819', potAmount: 1000, depositAmount: 250, playerCount: 4, token: 'USDC', isOpen: false),
    ];
  }

  Future<String> joinGame(String gameId, double amount, String token) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return '0xjoin$gameId';
  }

  Future<String> createGame(double depositAmount, String token, int maxPlayers) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return '0xcreate';
  }

  Future<double> getPlayerResult(String gameId, String address) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return 142;
  }
}
