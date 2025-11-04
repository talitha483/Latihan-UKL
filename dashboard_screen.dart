import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> menus = [
      {'icon': Icons.people, 'label': 'Data User', 'route': '/users', 'color': Colors.blue},
      {'icon': Icons.qr_code, 'label': 'Presensi', 'route': '/attendance', 'color': Colors.green},
      {'icon': Icons.history, 'label': 'Riwayat', 'route': '/history', 'color': Colors.orange},
      {'icon': Icons.analytics, 'label': 'Analisis', 'route': '/summary', 'color': Colors.purple},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Presensi'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: menus.map((menu) {
          return GestureDetector(
            onTap: () => Navigator.pushNamed(context, menu['route']),
            child: Container(
              decoration: BoxDecoration(
                color: menu['color'].withOpacity(0.15),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(menu['icon'], color: menu['color'], size: 48),
                  const SizedBox(height: 8),
                  Text(
                    menu['label'],
                    style: TextStyle(fontSize: 16, color: menu['color'], fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
