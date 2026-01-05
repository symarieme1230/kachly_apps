class BankCard {
  String number;
  String expiry;
  String cvv;
  String pin;
  String holderName;
  String type; // VISA, MASTERCARD
  double balance;
  bool isActive;

  BankCard({
    required this.number,
    required this.expiry,
    required this.cvv,
    required this.pin,
    required this.holderName,
    required this.type,
    required this.balance,
    this.isActive = true,
  });
}
