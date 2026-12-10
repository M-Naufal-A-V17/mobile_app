import 'package:flutter/material.dart';
import '../core/theme.dart';

class PaymentMethodsScreen extends StatelessWidget {
  const PaymentMethodsScreen({super.key});
  static const _m = <(IconData, String, String)>[
    (Icons.account_balance_wallet_rounded, 'Dompet Digital', 'Metode utama'),
    (Icons.account_balance_rounded, 'Transfer Bank', 'Virtual account'),
    (Icons.qr_code_2_rounded, 'QRIS', 'Pindai dari bank atau dompet apa pun'),
    (Icons.credit_card_rounded, 'Kartu Kredit/Debit', 'Visa, Mastercard'),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Metode Pembayaran', style: TextStyle(fontWeight: FontWeight.w800))),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          for (final e in _m)
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.line)),
              child: Row(children: [
                CircleAvatar(backgroundColor: AppColors.soft, child: Icon(e.$1, color: AppColors.primary)),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(e.$2, style: const TextStyle(fontWeight: FontWeight.w800)), Text(e.$3, style: const TextStyle(fontSize: 12, color: AppColors.muted))])),
              ]),
            ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Tambah metode belum tersedia di versi demo'))),
            icon: const Icon(Icons.add),
            label: const Text('Tambah metode'),
          ),
        ]),
      );
}