import 'package:flutter/material.dart';

import '../models/game_model.dart';
import '../services/contract_service.dart';
import '../services/wallet_service.dart';

class GameProvider extends ChangeNotifier {
  final WalletService walletService = WalletService();
  final ContractService contractService = ContractService();

  String? walletAddress;
  List<GameModel> activeGames = const [];

  Future<void> loadGames() async {
    activeGames = await contractService.getActiveGames();
    notifyListeners();
  }

  Future<void> connectWallet(WalletType type) async {
    walletAddress = await walletService.connect(type);
    notifyListeners();
  }

  String shortAddress() {
    if (walletAddress == null || walletAddress!.length < 10) return 'Not connected';
    final full = walletAddress!;
    return '0x${full.substring(2, 6)}...${full.substring(full.length - 4)}';
  }
}
