enum WalletType { metamask, coinbase, walletConnect }

class WalletService {
  String? _connectedAddress;

  Future<String> connect(WalletType type) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    _connectedAddress = '0x3f7a11b8d8c9f6d24a1c98ec74f1a4b0a8b19a2d';
    return _connectedAddress!;
  }

  Future<void> disconnect() async {
    _connectedAddress = null;
  }

  Future<double> getBalance(String tokenAddress) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return 1250;
  }

  Future<String> signTransaction() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return '0xmocktxhash';
  }
}
