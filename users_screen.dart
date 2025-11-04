import 'package:flutter/material.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final users = [
      {'name': 'Talitha Aurely', 'kelas': 'XI RPL 7'},
      {'name': 'Keyza Nadine', 'kelas': 'XI RPL 2'},
      {'name': 'Adinda Aprilia', 'kelas': 'XI RPL 3'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Data User"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: users.length,
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          final user = users[index];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.person, color: Colors.blue),
              title: Text(user['name']!),
              subtitle: Text(user['kelas']!),
            ),
          );
        },
      ),
    );
  }
}
