import 'package:shared_preferences/shared_preferences.dart';

class QuizController {
  Future<void> saveScore(int score) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('last_score', score);
  }

  Future<int> getScore() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('last_score') ?? 0;
  }
}
