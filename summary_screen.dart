import 'package:flutter/material.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final summary = {
      'total': 30,
      'hadir': 25,
      'terlambat': 3,
      'tidak_hadir': 2,
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text("Analisis Presensi"),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          Card(color: Colors.purple[50], child: ListTile(title: const Text("Total Hari Sekolah"), trailing: Text("${summary['total']}"))),
          Card(color: Colors.green[50], child: ListTile(title: const Text("Hadir"), trailing: Text("${summary['hadir']}"))),
          Card(color: Colors.orange[50], child: ListTile(title: const Text("Terlambat"), trailing: Text("${summary['terlambat']}"))),
          Card(color: Colors.red[50], child: ListTile(title: const Text("Tidak Hadir"), trailing: Text("${summary['tidak_hadir']}"))),
        ]),
      ),
    );
  }
}
