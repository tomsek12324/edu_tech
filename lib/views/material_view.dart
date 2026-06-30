import 'package:flutter/material.dart';

class MateriView extends StatelessWidget {
  const MateriView({super.key});

  final List<Map<String, String>> _daftarMateri = const [
    {
      'title': 'Modul 1: Pengenalan Flutter',
      'content':
          'Flutter adalah SDK open-source dari Google untuk membangun aplikasi multiplatform (Android, iOS, Web, Desktop) dari satu basis kode saja. Flutter menggunakan mesin render grafisnya sendiri sehingga performanya setara dengan aplikasi native.',
    },
    {
      'title': 'Modul 2: Widget dan Layouting',
      'content':
          'Di dalam Flutter, semua komponen UI adalah Widget. Komponen struktural dibagi menjadi dua: Stateless Widget (tampilan statis) dan Stateful Widget (tampilan dinamis/bisa berubah data). Untuk tata letak layout dasar, kita menggunakan Row (horizontal) dan Column (vertikal).',
    },
    {
      'title': 'Modul 3: Navigasi dan State',
      'content':
          'Navigasi di Flutter dikelola oleh Navigator menggunakan sistem Stack (tumpukan halaman) seperti Navigator.push() dan Navigator.pop(). State Management berfungsi mengelola aliran data aplikasi agar UI selalu sinkron dengan data terbaru secara real-time.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Materi Pembelajaran')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _daftarMateri.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.purple[100],
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(
                    color: Colors.deepPurple,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                _daftarMateri[index]['title']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Berpindah ke halaman detail materi sambil membawa data kontennya
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailMateriView(
                      title: _daftarMateri[index]['title']!,
                      content: _daftarMateri[index]['content']!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// HALAMAN DETAIL ISI MATERI
class DetailMateriView extends StatelessWidget {
  final String title;
  final String content;

  const DetailMateriView({
    super.key,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const Divider(height: 30, thickness: 1.5),
              Text(
                content,
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.6,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.justify,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
