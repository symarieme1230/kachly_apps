import '../data/fake_database.dart';
import '../models/bank_card.dart';

class BankService {
  static BankCard? verifyCard({
    required String number,
    required String expiry,
    required String cvv,
    required String pin,
  }) {
    try {
      return bankCardsDatabase.firstWhere(
        (card) =>
            card.number == number &&
            card.expiry == expiry &&
            card.cvv == cvv &&
            card.pin == pin &&
            card.isActive,
      );
    } catch (e) {
      return null;
    }
  }

  static bool debitCard(BankCard card, double amount) {
    if (card.balance >= amount) {
      card.balance -= amount;
      return true;
    }
    return false;
  }
}
