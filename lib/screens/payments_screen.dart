import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

/// Ödeme sayfası: sadece geçmiş ödemeler (alım / satım).
class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({super.key, this.embedded = false, this.onBack});

  /// Profil içinde gösterilirken true; navbar kalır, geri parent'tan gelir.
  final bool embedded;
  final VoidCallback? onBack;

  static const List<_Transaction> _transactions = [
    _Transaction(description: 'Eames Style Chair', amount: '€45', date: 'Feb 18, 2025', isSale: true),
    _Transaction(description: 'Honda Civic 2018', amount: '€12,000', date: 'Feb 12, 2025', isSale: true),
    _Transaction(description: 'iPhone 13 Pro Max', amount: '€500', date: 'Feb 10, 2025', isSale: false),
    _Transaction(description: 'Canon AE-1 Program', amount: '€250', date: 'Feb 5, 2025', isSale: true),
    _Transaction(description: 'Nike Air Max 90', amount: '€85', date: 'Feb 3, 2025', isSale: false),
  ];

  Widget _buildContent(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          Text(
            'Payment history',
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.grayText,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 12),
          ..._transactions.map((t) => _TransactionRow(transaction: t)),
          SizedBox(height: MediaQuery.of(context).padding.bottom + 24),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (embedded) {
      return _buildContent(context);
    }
    return Scaffold(
      backgroundColor: AppTheme.pureWhite,
      appBar: AppBar(
        backgroundColor: AppTheme.pureWhite,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppTheme.pureBlack, size: 22),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Payments',
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppTheme.pureBlack,
          ),
        ),
      ),
      body: _buildContent(context),
    );
  }
}

class _Transaction {
  const _Transaction({
    required this.description,
    required this.amount,
    required this.date,
    required this.isSale,
  });

  final String description;
  final String amount;
  final String date;
  /// true = satım (sale), false = alım (purchase)
  final bool isSale;
}

class _TransactionRow extends StatelessWidget {
  const _TransactionRow({required this.transaction});

  final _Transaction transaction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.description,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.pureBlack,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: transaction.isSale
                            ? AppTheme.activeGreen.withOpacity(0.15)
                            : AppTheme.lightGray,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        transaction.isSale ? 'Sale' : 'Purchase',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: transaction.isSale ? AppTheme.activeGreen : AppTheme.grayText,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      transaction.date,
                      style: GoogleFonts.inter(fontSize: 12, color: AppTheme.grayText),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Text(
            '${transaction.isSale ? '+' : '-'}${transaction.amount}',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: transaction.isSale ? AppTheme.activeGreen : AppTheme.pureBlack,
            ),
          ),
        ],
      ),
    );
  }
}
