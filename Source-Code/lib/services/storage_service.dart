import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_progress.dart';

class StorageService {
  static const String _progressKey = 'posterly_user_progress_v1';

  Future<UserProgress> loadProgress() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_progressKey);
      if (raw == null || raw.isEmpty) return const UserProgress();
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return UserProgress.fromJson(decoded);
    } catch (_) {
      return const UserProgress();
    }
  }

  Future<void> saveProgress(UserProgress progress) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_progressKey, jsonEncode(progress.toJson()));
    } catch (_) {
      // Ignore persistence errors in restricted test environments.
    }
  }
}
