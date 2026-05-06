import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const WorkshopPage(),
    );
  }
}

class WorkshopPage extends StatelessWidget {
  const WorkshopPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Workshop Kampus Syihabudien")),
      // Menggunakan ListView agar rapi dan scrollable
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: 5, // Contoh jumlah data
        itemBuilder: (context, index) {
          return Card(
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Judul Workshop
                  const Text(
                    "Workshop Penggunaan AI Dasar",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),

                  // 2. Tanggal
                  const Text(
                    "📅 Tanggal: 18 April 2026",
                    style: TextStyle(color: Colors.grey),
                  ),

                  // 3. Lokasi
                  const Text(
                    "📍 Lokasi: Aula UNPAM",
                    style: TextStyle(color: Colors.grey),
                  ),

                  // 4. Kuota
                  const Text(
                    "👥 Kuota: 50/100 Peserta",
                    style: TextStyle(color: Color.fromARGB(255, 45, 87, 159)),
                  ),

                  const Divider(height: 24),

                  // 5. Tombol Daftar
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      child: const Text("DAFTAR SEKARANG"),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
