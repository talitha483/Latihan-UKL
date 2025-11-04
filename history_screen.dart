import 'package:flutter/material.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final history = [
      {'date': '01 Nov 2025', 'status': 'Hadir'},
      {'date': '02 Nov 2025', 'status': 'Terlambat'},
      {'date': '03 Nov 2025', 'status': 'Hadir'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Riwayat Presensi"),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: history.length,
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          final h = history[index];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.calendar_today, color: Colors.orange),
              title: Text(h['date']!),
              subtitle: Text('Status: ${h['status']}'),
            ),
          );
        },
      ),
    );
  }
}
