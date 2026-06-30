import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Simulasi API Publik / Custom Endpoint Anda
  Future<List<String>> fetchMateri() async {
    try {
      // Contoh endpoint publik (sesuaikan dengan API Anda atau gunakan mock delay)
      final response = await http
          .get(Uri.parse('https://jsonplaceholder.typicode.com/posts?_limit=5'))
          .timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        List data = json.decode(response.body);
        return data.map((item) => item['title'].toString()).toList();
      } else {
        throw Exception('Gagal memuat materi dari server.');
      }
    } catch (e) {
      // Kondisi saat error / offline (ditampilkan ke user)
      throw Exception('Koneksi terputus atau server bermasalah.');
    }
  }
}
