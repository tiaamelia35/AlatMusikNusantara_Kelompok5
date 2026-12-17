import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/instrument_model.dart';
import '../models/user_profile.dart';
import 'dummy_data.dart';

class FavoriteManager {
  static final FavoriteManager _instance = FavoriteManager._internal();
  factory FavoriteManager() => _instance;
  FavoriteManager._internal();

  // ValueNotifier agar layar Favorit / Beranda otomatis terupdate saat ada perubahan favorit
  final ValueNotifier<int> favoriteNotifier = ValueNotifier<int>(0);

  String _getUserKey() {
    final email = UserProfile().email.trim().toLowerCase();
    if (email.isEmpty) return 'guest_user';
    return email.replaceAll(RegExp(r'[^a-z0-9_]'), '_');
  }

  /// Memuat daftar instrumen favorit dari penyimpanan lokal (SharedPreferences)
  Future<void> loadUserFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userKey = _getUserKey();
      final savedIds = prefs.getStringList('fav_ids_$userKey');

      if (savedIds != null) {
        // Terapkan status favorit ke daftar instrumen
        for (final item in DummyData.instruments) {
          item.isFavorite = savedIds.contains(item.id);
        }
      } else {
        // Jika akun baru/belum pernah simpan, beri favorit default awal jika ada
        final defaultFavs = ['2', '1', '6', '15']; // Sasando, Angklung, Sampe, Gamelan
        final initialIds = <String>[];

        for (final item in DummyData.instruments) {
          if (defaultFavs.contains(item.id)) {
            item.isFavorite = true;
            initialIds.add(item.id);
          } else {
            item.isFavorite = false;
          }
        }
        await prefs.setStringList('fav_ids_$userKey', initialIds);
      }
    } catch (e) {
      debugPrint('Error loading favorites: $e');
    } finally {
      favoriteNotifier.value++;
    }
  }

  /// Menyimpan status favorit ke penyimpanan lokal
  Future<void> saveUserFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userKey = _getUserKey();
      final favoriteIds = DummyData.instruments
          .where((item) => item.isFavorite)
          .map((item) => item.id)
          .toList();

      await prefs.setStringList('fav_ids_$userKey', favoriteIds);
    } catch (e) {
      debugPrint('Error saving favorites: $e');
    }
  }

  /// Toggle status favorit pada suatu instrumen
  Future<void> toggleFavorite(InstrumentModel instrument) async {
    instrument.isFavorite = !instrument.isFavorite;
    await saveUserFavorites();
    favoriteNotifier.value++;
  }
}
