import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/transaction.dart';

class BuyPackageScreen extends StatefulWidget {
  final User user;
  const BuyPackageScreen({required this.user, super.key});

  @override
  State<BuyPackageScreen> createState() => _BuyPackageScreenState();
}

class _BuyPackageScreenState extends State<BuyPackageScreen> {
  final phoneController = TextEditingController();
  String? selectedOperator;
  int? selectedAmount;
  bool isLoading = false;

  // Liste des opérateurs avec des couleurs distinctives
  final List<Map<String, dynamic>> operators = [
    {'name': 'Mauritel', 'color': Color(0xFF2196F3)}, // Bleu
    {'name': 'Matel', 'color': Color(0xFF4CAF50)}, // Vert
    {'name': 'Chingitel', 'color': Color(0xFF9C27B0)}, // Violet
  ];

  // Liste des montants fixes
  final List<int> amounts = [10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 150];
  final List<int> quickAmounts = [10, 20, 50, 100];

  void buyPackage() async {
    String phone = phoneController.text.trim();

    if (selectedOperator == null || selectedAmount == null || phone.isEmpty) {
      _showError('Veuillez remplir tous les champs');
      return;
    }

    // Empêcher l'utilisateur de se recharger lui-même
    if (phone == widget.user.phone) {
      _showError('Impossible de recharger votre propre numéro');
      return;
    }

    if (widget.user.balance < selectedAmount!) {
      _showError('Solde insuffisant');
      return;
    }

    setState(() => isLoading = true);

    // Simulation de traitement
    await Future.delayed(const Duration(seconds: 1));

    final transaction = TransactionModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      type: 'forfait mobile',
      amount: selectedAmount!.toDouble(),
      date: DateTime.now(),
      status: 'succeeded',
      description: 'Forfait $selectedOperator de $selectedAmount € pour $phone',
    );

    setState(() {
      isLoading = false;
      widget.user.balance -= selectedAmount!;
      widget.user.transactions.add(transaction);
    });

    _showSuccess();

    Future.delayed(const Duration(seconds: 1), () {
      Navigator.pop(context, transaction);
    });
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red[400],
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _showSuccess() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Color(0xFF4CAF50).withOpacity(0.1),
                borderRadius: BorderRadius.circular(40),
              ),
              child: Icon(
                Icons.check_circle,
                color: Color(0xFF4CAF50),
                size: 50,
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Forfait acheté !',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
            SizedBox(height: 10),
            Text(
              '$selectedAmount €',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4CAF50),
              ),
            ),
            SizedBox(height: 5),
            Text(
              'pour $selectedOperator',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF4CAF50),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 15),
                ),
                child: Text('Continuer', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _selectQuickAmount(int amount) {
    setState(() {
      selectedAmount = amount;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Achat forfait",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Titre
            Text(
              'Recharge mobile',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
            SizedBox(height: 5),
            Text(
              'Achetez un forfait pour vous ou un proche',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            SizedBox(height: 30),

            // Champ téléphone
            _buildPhoneField(),
            SizedBox(height: 25),

            // Sélection opérateur
            Text(
              'Opérateur',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey[800],
              ),
            ),
            SizedBox(height: 12),
            _buildOperatorSelector(),
            SizedBox(height: 25),

            // Montants rapides
            Text(
              'Montant rapide',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey[800],
              ),
            ),
            SizedBox(height: 12),
            _buildQuickAmounts(),
            SizedBox(height: 25),

            // Tous les montants
            Text(
              'Tous les montants',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey[800],
              ),
            ),
            SizedBox(height: 12),
            _buildAllAmounts(),
            SizedBox(height: 30),

            // Solde
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Solde disponible',
                        style: TextStyle(color: Colors.grey[600], fontSize: 14),
                      ),
                      SizedBox(height: 5),
                      Text(
                        '${widget.user.balance.toStringAsFixed(2)} €',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF4CAF50),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Color(0xFF4CAF50).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Wallet',
                      style: TextStyle(
                        color: Color(0xFF4CAF50),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),

            // Bouton d'achat
            _buildBuyButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildPhoneField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Numéro de téléphone',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.grey[800],
          ),
        ),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: TextField(
            controller: phoneController,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              hintText: 'Entrez le numéro',
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(16),
              prefixIcon: Icon(Icons.phone, color: Color(0xFF4CAF50)),
            ),
            style: TextStyle(fontSize: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildOperatorSelector() {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: operators.map((op) {
        bool isSelected = selectedOperator == op['name'];
        return GestureDetector(
          onTap: () {
            setState(() {
              selectedOperator = op['name'];
            });
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected ? op['color'] : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? op['color'] as Color : Colors.grey[300]!,
                width: isSelected ? 2 : 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              op['name'],
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : Colors.black,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildQuickAmounts() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: quickAmounts.map((amount) {
          bool isSelected = selectedAmount == amount;
          return GestureDetector(
            onTap: () => _selectQuickAmount(amount),
            child: Container(
              margin: EdgeInsets.only(right: 12),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? Color(0xFF4CAF50) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? Color(0xFF4CAF50) : Colors.grey[300]!,
                  width: isSelected ? 2 : 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                '$amount €',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : Color(0xFF4CAF50),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildAllAmounts() {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: amounts.map((amount) {
        bool isSelected = selectedAmount == amount;
        return GestureDetector(
          onTap: () {
            setState(() {
              selectedAmount = amount;
            });
          },
          child: Container(
            width: 80,
            height: 50,
            decoration: BoxDecoration(
              color: isSelected ? Color(0xFF4CAF50) : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? Color(0xFF4CAF50) : Colors.grey[300]!,
                width: isSelected ? 2 : 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Center(
              child: Text(
                '$amount €',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : Colors.grey[800],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildBuyButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: isLoading
          ? ElevatedButton(
              onPressed: null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF4CAF50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 3,
                ),
              ),
            )
          : ElevatedButton(
              onPressed:
                  selectedOperator != null &&
                      selectedAmount != null &&
                      phoneController.text.isNotEmpty
                  ? buyPackage
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    selectedOperator != null &&
                        selectedAmount != null &&
                        phoneController.text.isNotEmpty
                    ? Color(0xFF4CAF50)
                    : Colors.grey[300],
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 2,
              ),
              child: Text(
                'Acheter le forfait',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
    );
  }
}
