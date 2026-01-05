import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../models/bank_card.dart';

/// ============================
/// LISTE DES UTILISATEURS
/// ============================
List<User> users = [];

/// ============================
/// UTILISATEUR CONNECTÉ
/// ============================
User? currentUser;

/// ============================
/// UTILISATEURS PAR DÉFAUT
/// ============================
List<User> defaultUsers = [
  User(name: 'Aminata Diallo', phone: '22222222', pin: '1234', balance: 3000),
  User(name: 'Moussa Ba', phone: '33333333', pin: '0000', balance: 3000),
];

/// ============================
/// CHARGER LES UTILISATEURS
/// ============================
Future<void> loadUsers() async {
  final prefs = await SharedPreferences.getInstance();
  final List<String>? usersJson = prefs.getStringList('users');

  users.clear();

  // 👉 PREMIER LANCEMENT
  if (usersJson == null || usersJson.isEmpty) {
    users.addAll(defaultUsers);
    await saveUsers();
    return;
  }

  // 👉 LANCEMENTS SUIVANTS
  for (String jsonUser in usersJson) {
    final Map<String, dynamic> data = jsonDecode(jsonUser);
    users.add(
      User(
        name: data['name'],
        phone: data['phone'],
        pin: data['pin'],
        balance: (data['balance'] as num).toDouble(),
      ),
    );
  }
}

/// ============================
/// SAUVEGARDER LES UTILISATEURS
/// ============================
Future<void> saveUsers() async {
  final prefs = await SharedPreferences.getInstance();

  final List<String> usersJson = users.map((u) {
    return jsonEncode({
      'name': u.name,
      'phone': u.phone,
      'pin': u.pin,
      'balance': u.balance,
    });
  }).toList();

  await prefs.setStringList('users', usersJson);
}

/// ============================
/// AJOUTER UN NOUVEL UTILISATEUR
/// ============================
Future<void> addUser(User user) async {
  users.add(user);
  await saveUsers();
}

/// ============================
/// FAKE CARTES BANCAIRES
/// ============================
List<BankCard> bankCardsDatabase = [
  BankCard(
    number: "4111 1111 1111 1111",
    expiry: "12/26",
    cvv: "123",
    pin: "0000",
    holderName: "AMINATA DIALLO",
    type: "VISA",
    balance: 50000,
  ),
];
