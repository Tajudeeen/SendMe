// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';

class ClientWalletPage extends StatefulWidget {
  final double balance;
  final List<Transaction> transactions;

  const ClientWalletPage({
    super.key,
    required this.balance,
    required this.transactions,
  });

  @override
  State<ClientWalletPage> createState() => _ClientWalletPageState();
}

class _ClientWalletPageState extends State<ClientWalletPage> {
  final TextEditingController _withdrawController = TextEditingController();
  String? _withdrawError;

  @override
  void dispose() {
    _withdrawController.dispose();
    super.dispose();
  }

  void _attemptWithdraw() {
    final input = _withdrawController.text.trim();
    if (input.isEmpty) {
      setState(() => _withdrawError = 'Please enter an amount');
      return;
    }
    final amount = double.tryParse(input);
    if (amount == null || amount <= 0) {
      setState(() => _withdrawError = 'Enter a valid positive number');
      return;
    }
    if (amount > widget.balance) {
      setState(() => _withdrawError = 'Insufficient balance');
      return;
    }
    setState(() => _withdrawError = null);
    // Trigger withdrawal logic here
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Withdrawal of ₦${amount.toStringAsFixed(2)} requested'),
      ),
    );
    _withdrawController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SendmeColors.bg,
      appBar: AppBar(
        title: const Text('Wallet'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: SendmeColors.bg,
        foregroundColor: SendmeColors.primary,
      ),
      body: Column(
        children: [
          // balance card with icon and subtle shadow
          Container(
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 24),
            decoration: BoxDecoration(
              gradient: SendmeColors.sendmeGradient,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: SendmeColors.primary.withOpacity(0.3),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.account_balance_wallet_outlined,
                  color: Colors.white,
                  size: 38,
                ),
                const SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Current Balance',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '₦${widget.balance.toStringAsFixed(2)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // withdraw section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: SendmeColors.card,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: SendmeColors.primary.withOpacity(0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Withdraw Funds',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                      color: SendmeColors.primary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _withdrawController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Enter amount to withdraw',
                      prefixText: '₦ ',
                      errorText: _withdrawError,
                      filled: true,
                      fillColor: SendmeColors.bg,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: BorderSide(
                          color: SendmeColors.accent.withOpacity(0.7),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _attemptWithdraw,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        backgroundColor: SendmeColors.accent,
                        foregroundColor: Colors.black,
                      ),
                      child: const Text(
                        'Withdraw',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // transactions header with subtle padding
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Recent Transactions',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: SendmeColors.primary,
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // transactions list or empty state
          Expanded(
            child: widget.transactions.isEmpty
                ? _emptyState()
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: widget.transactions.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final tx = widget.transactions[index];
                      return _transactionTile(tx);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Text(
          'No transactions yet.\nStart earning and see your activity here.',
          style: TextStyle(
            fontSize: 16,
            color: SendmeColors.textMuted.withOpacity(0.85),
            height: 1.4,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _transactionTile(Transaction tx) {
    final isCredit = tx.type == TransactionType.credit;
    final amountColor = isCredit ? Colors.green : Colors.red;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: SendmeColors.card,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: SendmeColors.primary.withOpacity(0.06),
            blurRadius: 14,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(
            isCredit ? Icons.arrow_downward : Icons.arrow_upward,
            color: amountColor,
            size: 30,
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tx.description,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 17,
                    color: SendmeColors.primary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  _formatDate(tx.date),
                  style: TextStyle(
                    fontSize: 13,
                    color: SendmeColors.textMuted.withOpacity(0.8),
                  ),
                ),
                if (tx.note != null && tx.note!.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    tx.note!,
                    style: TextStyle(
                      fontSize: 13,
                      fontStyle: FontStyle.italic,
                      color: SendmeColors.textMuted.withOpacity(0.6),
                    ),
                  ),
                ],
              ],
            ),
          ),
          Text(
            '${isCredit ? '+' : '-'}₦${tx.amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: amountColor,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }
}

enum TransactionType { credit, debit }

class Transaction {
  final String description;
  final double amount;
  final DateTime date;
  final TransactionType type;
  final String? note; // optional extra info for transaction
  final String id;

  Transaction({
    required this.description,
    required this.amount,
    required this.date,
    required this.type,
    this.note,
    required this.id,
  });
}
