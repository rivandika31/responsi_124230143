import 'package:flutter/material.dart';
import '../data/favorite_db.dart';


class FavoriteProvider extends ChangeNotifier {
  List<Map<String, dynamic>> favorites = [];

  FavoriteProvider() {
    load();
  }

  Future<void> load() async {
    favorites = await FavoriteDB.getAll();
    notifyListeners();
  }

  Future<void> add(Map<String, dynamic> data) async {
    await FavoriteDB.insert(data);
    await load();
  }

  Future<void> remove(String id) async {
    await FavoriteDB.delete(id);
    await load();
  }

  Future<bool> exists(String id) async {
    return FavoriteDB.exists(id);
  }
}