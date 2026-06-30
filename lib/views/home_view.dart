import 'package:flutter/material.dart';
import 'quiz_view.dart' as kuis;
import 'material_view.dart';

class HomeView extends StatelessWidget {
  final String username;
  const HomeView({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Halo, $username')),
      body: SafeArea(
        child: ListView(
          children: [
            ListTile(
              leading: const Icon(Icons.book, color: Colors.blue),
              title: const Text('Materi Pembelajaran'),
              subtitle: const Text('Modul pembelajaran interaktif'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const _MateriViewAlias(),
                ), // Memanggil kelas MateriView yang ada di dalam file material_view.dart
              ),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.quiz, color: Colors.orange),
              title: const Text('Kuis Interaktif'),
              subtitle: const Text('Uji pemahaman Anda'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const kuis.QuizView()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Shortcut alias supya tidak perlu mengubah isi kelas di dalam file material_view.dart
class _MateriViewAlias extends StatelessWidget {
  const _MateriViewAlias();
  @override
  Widget build(BuildContext context) => const MateriView();
}
