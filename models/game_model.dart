class GameModel {
  final String id;
  final double potAmount;
  final double depositAmount;
  final int playerCount;
  final String token;
  final bool isOpen;

  const GameModel({
    required this.id,
    required this.potAmount,
    required this.depositAmount,
    required this.playerCount,
    required this.token,
    required this.isOpen,
  });
}
