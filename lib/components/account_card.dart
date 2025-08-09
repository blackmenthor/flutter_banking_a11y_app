import 'package:flutter/material.dart';

class AccountCard extends StatelessWidget {
  final String accountName;
  final String accountNumber;
  final String balance;
  final bool isBalanceVisible;
  final VoidCallback? onToggleBalance;
  final VoidCallback? onViewActivity;

  const AccountCard({
    super.key,
    required this.accountName,
    required this.accountNumber,
    required this.balance,
    this.isBalanceVisible = false,
    this.onToggleBalance,
    this.onViewActivity,
  });

  String get _maskedAccountNumber {
    if (accountNumber.length >= 4) {
      return '••••• •••• ${accountNumber.substring(accountNumber.length - 4)}';
    }
    return accountNumber;
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Main account card',
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                Semantics(
                  label: 'Account type: $accountName',
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.orange[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.account_balance, color: Colors.orange),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        accountName,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      Semantics(
                        label: 'Account number ending in ${accountNumber.substring(accountNumber.length - 4)}',
                        child: Text(
                          _maskedAccountNumber,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Semantics(
                  label: 'Account balance: $balance, ${isBalanceVisible ? 'visible' : 'hidden'}',
                  child: Text(
                    balance,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Semantics(
                  label: isBalanceVisible ? 'Hide balance' : 'Show balance',
                  hint: 'Double tap to ${isBalanceVisible ? 'hide' : 'show'} balance',
                  button: true,
                  child: InkWell(
                    onTap: onToggleBalance,
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      width: 44,
                      height: 44,
                      padding: const EdgeInsets.all(10),
                      child: Icon(
                        isBalanceVisible ? Icons.visibility : Icons.visibility_off,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Semantics(
              label: 'Recent activity',
              hint: 'Double tap to view recent transactions',
              button: true,
              child: InkWell(
                onTap: onViewActivity,
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Aktivitas Terakhir',
                        style: TextStyle(
                          color: Colors.grey[700],
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.keyboard_arrow_down, color: Colors.grey[600]),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}