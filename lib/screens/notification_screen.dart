import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/dummy_data.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Notifikasi', style: TextStyle(fontWeight: FontWeight.w800))),
        body: ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: notifications.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (_, i) => Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.line)),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const CircleAvatar(radius: 18, backgroundColor: AppColors.soft, child: Icon(Icons.notifications_rounded, size: 18, color: AppColors.primary)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(notifications[i].$1, style: const TextStyle(fontWeight: FontWeight.w800)),
                Text(notifications[i].$2, style: const TextStyle(fontSize: 13, color: AppColors.muted)),
              ])),
            ]),
          ),
        ),
      );
}