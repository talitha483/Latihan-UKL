import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // untuk format tanggal

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  final nameController = TextEditingController();
  String? selectedStatus;
  DateTime? selectedDate; // variabel untuk menyimpan tanggal yang dipilih

  // Fungsi untuk menampilkan date picker
  Future<void> _pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(), // default tanggal hari ini
      firstDate: DateTime(2024),   
      lastDate: DateTime(2026),   
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Presensi Hari Ini"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Nama Siswa'),
            ),
            const SizedBox(height: 16),

            // Pilihan status hadir
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Status'),
              items: const [
                DropdownMenuItem(value: 'Hadir', child: Text('Hadir')),
                DropdownMenuItem(value: 'Terlambat', child: Text('Terlambat')),
                DropdownMenuItem(value: 'Tidak Hadir', child: Text('Tidak Hadir')),
              ],
              onChanged: (v) => setState(() => selectedStatus = v),
            ),
            const SizedBox(height: 16),

            // Tombol pilih tanggal (DatePicker)
            InkWell(
              onTap: () => _pickDate(context),
              child: InputDecorator(
                decoration: const InputDecoration(
                  labelText: 'Tanggal Presensi',
                  border: OutlineInputBorder(),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      selectedDate == null
                          ? 'Pilih tanggal'
                          : DateFormat('dd MMM yyyy').format(selectedDate!),
                      style: const TextStyle(fontSize: 16),
                    ),
                    const Icon(Icons.calendar_today, color: Colors.green),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Tombol simpan
            ElevatedButton(
              onPressed: () {
                if (nameController.text.isEmpty ||
                    selectedStatus == null ||
                    selectedDate == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Lengkapi semua data terlebih dahulu!')),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        '${nameController.text} tercatat sebagai $selectedStatus pada ${DateFormat('dd MMM yyyy').format(selectedDate!)}',
                      ),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text(
                "Simpan Presensi",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
