class TransactionModel {
  String id;
  String type; // recharge, send, package, bill
  double amount;
  DateTime date;
  String status; // succeeded, failed
  String description;

  TransactionModel({
    required this.id,
    required this.type,
    required this.amount,
    required this.date,
    required this.status,
    required this.description,
  });
}
