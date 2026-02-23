class HistoryEntry {
  final String gameId;
  final String date;
  final int playerCount;
  final double depositAmount;
  final double amount;
  final bool isWin;
  final String token;
  final String txHash;

  const HistoryEntry({
    required this.gameId,
    required this.date,
    required this.playerCount,
    required this.depositAmount,
    required this.amount,
    required this.isWin,
    required this.token,
    required this.txHash,
  });
}
