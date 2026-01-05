import 'package:flutter/material.dart';
import '../models/transaction.dart';

class TransactionDetailScreen extends StatelessWidget {
  final TransactionModel transaction;
  const TransactionDetailScreen({required this.transaction, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Détails transaction")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Type: ${transaction.type}',
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              'Montant: ${transaction.amount} MRU',
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              'Date: ${transaction.date}',
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              'Description: ${transaction.description}',
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
