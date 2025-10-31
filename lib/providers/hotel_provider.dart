import 'package:flutter/material.dart';
import 'package:mytravaly/services/api_service.dart';
import '../models/hotel_model.dart';

class HotelProvider extends ChangeNotifier {
  List<Hotel> hotels = [];
  bool isLoading = false;
  int _page = 1;
  bool hasMore = true;

  Future<void> fetchHotels({bool refresh = false}) async {
    if (isLoading) return;
    if (refresh) {
      _page = 1;
      hotels.clear();
      hasMore = true;
    }

    isLoading = true;
    notifyListeners();

    final data = {
      "action": "popularStay",
      "popularStay": {
        "limit": 10,
        "page":_page,
        "entityType": "Any",  //hotel, resort, Home Stay, Camp_sites/tent, Any
        "filter": {
          "searchType": "byRandom", //byCity, byState, byCountry, byRandom,
          "searchTypeInfo": {
            "country": "India",
            "state": "Jharkhand",
            "city": "Jamshedpur"
          }
        },
        "currency": "INR",
      },
    };

    try {
      final response = await ApiService.commonPost('', data);

      if (response is Map<String, dynamic>) {
        final res = HotelResponse.fromJson(response);
        if (res.data.isNotEmpty) {
          hotels.addAll(res.data);
          _page++;
        } else {
          hasMore = false;
        }
      } else {
        debugPrint("❌ Unexpected response format: ${response.data}");
      }
    } catch (e) {
      debugPrint('❌ Fetch error: $e');
    }

    isLoading = false;
    notifyListeners();
  }
}
