import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/models.dart';
import '../data/ticket_store.dart';
import 'ticket_screen.dart';

class MyTicketsScreen extends StatefulWidget {
  const MyTicketsScreen({super.key});
  @override
  State<MyTicketsScreen> createState() => _MyTicketsScreenState();
}

class _MyTicketsScreenState extends State<MyTicketsScreen> {
  int _tab = 0; // 0 = aktif, 1 = riwayat

  @override
  Widget build(BuildContext context) => SafeArea(
        child: ValueListenableBuilder<List<Ticket>>(
          valueListenable: myTickets,
          builder: (_, all, __) {
            final list = all.where((t) => t.isPast == (_tab == 1)).toList();
            return ListView(padding: const EdgeInsets.fromLTRB(20, 20, 20, 110), children: [
              const Text('Tiket Saya', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
              const SizedBox(height: 16),
              SegmentedButton<int>(
                segments: const [ButtonSegment(value: 0, label: Text('Aktif')), ButtonSegment(value: 1, label: Text('Riwayat'))],
                selected: {_tab},
                onSelectionChanged: (s) => setState(() => _tab = s.first),
              ),
              const SizedBox(height: 16),
              if (list.isEmpty)
                Padding(padding: const EdgeInsets.only(top: 80), child: Center(child: Text(_tab == 0 ? 'Belum ada tiket aktif.\nYuk pesan tiket pertamamu!' : 'Belum ada riwayat nonton.', textAlign: TextAlign.center, style: const TextStyle(color: AppColors.muted)))),
              for (final t in list)
                GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TicketScreen(ticket: t))),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.line)),
                    child: Row(children: [
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(t.movie.title, style: const TextStyle(fontWeight: FontWeight.w800)),
                        Text('${t.cinema.name} · ${t.date} · ${t.time}', style: const TextStyle(fontSize: 12, color: AppColors.muted)),
                        Text('Kursi ${t.seats.join(', ')}', style: const TextStyle(fontSize: 12, color: AppColors.muted)),
                      ])),
                      const Icon(Icons.qr_code_2_rounded, size: 36),
                    ]),
                  ),
                ),
            ]);
          },
        ),
      );
}