import 'package:flutter/material.dart';
import '../data/api_service.dart';
import '../data/restaurant.dart';


class RestaurantProvider extends ChangeNotifier {
  final ApiService _api = ApiService();
  List<Restaurant> restaurants = [];
  bool loading = false;


  Future<void> fetchList() async {
    loading = true; notifyListeners();
    try {
      final list = await _api.getList();
      restaurants = list.map((e) => Restaurant.fromJson(e)).toList();
    } catch (e) {
      restaurants = [];
    }
    loading = false; notifyListeners();
  }


  Future<void> search(String q) async {
    loading = true; notifyListeners();
    try {
      final list = await _api.search(q);
      restaurants = list.map((e) => Restaurant.fromJson(e)).toList();
    } catch (e) {
      restaurants = [];
    }
    loading = false; notifyListeners();
  }
}