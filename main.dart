import 'package:flutter/material.dart';
import 'package:presensi_ui/screens/attendance_screen.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/users_screen.dart';
import 'screens/history_screen.dart';
import 'screens/summary_screen.dart';

void main() {
  runApp(const PresensiApp());
}

class PresensiApp extends StatelessWidget {
  const PresensiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Presensi Online RPL',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
        fontFamily: 'Poppins',
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/users': (context) => const UsersScreen(),
        '/attendance': (context) => const AttendanceScreen(),
        '/history': (context) => const HistoryScreen(),
        '/summary': (context) => const SummaryScreen(),
      },
    );
  }
}
