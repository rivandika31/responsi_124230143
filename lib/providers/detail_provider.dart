import 'package:flutter/material.dart';
import '../data/api_service.dart';
import '../data/restaurant_detail.dart';


class DetailProvider extends ChangeNotifier {
  final ApiService _api = ApiService();
  RestaurantDetail? detail;
  bool loading = false;


  Future<void> fetchDetail(String id) async {
    loading = true; notifyListeners();
    try {
      final json = await _api.getDetail(id);
      detail = RestaurantDetail.fromJson(json);
    } catch (e) {
      detail = null;
    }
    loading = false; notifyListeners();
  }
}