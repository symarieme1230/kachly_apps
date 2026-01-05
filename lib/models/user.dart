import 'bank_card.dart';
import 'transaction.dart';

class User {
  String name;
  String phone;
  String pin; // PIN de connexion (PAS carte bancaire)
  double balance;
  List<BankCard> cards;
  List<TransactionModel> transactions;

  User({
    required this.name,
    required this.phone,
    required this.pin,
    this.balance = 0,
    List<BankCard>? cards,
    List<TransactionModel>? transactions,
  }) : cards = cards ?? [],
       transactions = transactions ?? [];
}
