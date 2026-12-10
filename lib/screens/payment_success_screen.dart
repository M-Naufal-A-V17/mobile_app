import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/models.dart';
import '../data/ticket_store.dart';
import 'ticket_screen.dart';

/// Dibuka setelah pembayaran terverifikasi: membuat tiket lalu menampilkan e-tiket.
class PaymentSuccessScreen extends StatefulWidget {
  final Booking booking;
  final String method;
  final int total;
  const PaymentSuccessScreen({super.key, required this.booking, required this.method, required this.total});
  @override
  State<PaymentSuccessScreen> createState() => _PaymentSuccessScreenState();
}

class _PaymentSuccessScreenState extends State<PaymentSuccessScreen> {
  @override
  void initState() {
    super.initState();
    _finish();
  }

  Future<void> _finish() async {
    final n = DateTime.now();
    final t = Ticket(code: 'TKT${(n.millisecondsSinceEpoch % 1000000).toString().padLeft(6, '0')}', method: widget.method, booking: widget.booking, total: widget.total);
    await addTicket(t);
    await Future.delayed(const Duration(milliseconds: 1500));
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => TicketScreen(ticket: t, fromPurchase: true)), (r) => r.isFirst);
  }

  @override
  Widget build(BuildContext context) => const PopScope(
        canPop: false,
        child: Scaffold(
          body: Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              CircleAvatar(radius: 40, backgroundColor: AppColors.soft, child: Icon(Icons.check_rounded, size: 48, color: AppColors.primary)),
              SizedBox(height: 16),
              Text('Pembayaran berhasil', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
              SizedBox(height: 4),
              Text('Menyiapkan e-tiketmu...', style: TextStyle(color: AppColors.muted)),
            ]),
          ),
        ),
      );
}