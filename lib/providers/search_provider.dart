import 'package:flutter/cupertino.dart';
import 'package:mytravaly/models/search_result_model.dart';
import 'package:mytravaly/services/api_service.dart';

class SearchProvider extends ChangeNotifier {
  List<Hotel> hotels = [];
  bool isLoading = false;
  int _page = 1;
  bool hasMore = true;

  Future<void> listApiCall({bool refresh = false,String? text}) async {
    if (isLoading) return;
    if (refresh) {
      _page = 1;
      hotels.clear();
      hasMore = true;
    }

    isLoading = true;
    notifyListeners();

    // final data = {
    //   "action": "popularStay",
    //   "popularStay": {
    //     "limit": 10,
    //     "page":_page,
    //     "entityType": "Any",  //hotel, resort, Home Stay, Camp_sites/tent, Any
    //     "filter": {
    //       "searchType": "byRandom", //byCity, byState, byCountry, byRandom,
    //       "searchTypeInfo": {
    //         "country": "India",
    //         "state": "Jharkhand",
    //         "city": "Jamshedpur"
    //       }
    //     },
    //     "currency": "INR",
    //   },
    // };


    final data = {
      "action": "getSearchResultListOfHotels",
      "getSearchResultListOfHotels": {
        "searchCriteria": {
          "checkIn": "2025-11-11",
          "checkOut": "2026-07-12",
          "rooms": 2,
          "adults": 2,
          "children": 0,
          "searchType": "hotelIdSearch", //hotelIdSearch, streetSearch, citySearch, stateSearch, countrySearch, searchByKeywords
          "searchQuery": [
            text
          ],
          "accommodation": [
            "all",
            "hotel" //allowed "hotel","resort","Boat House","bedAndBreakfast","guestHouse","Holidayhome","cottage","apartment","Home Stay", "hostel","Guest House","Camp_sites/tent","co_living","Villa","Motel","Capsule Hotel","Dome Hotel","all"
          ],
          "arrayOfExcludedSearchType":[
            "street" //allowed street, city, state, country
          ],
          "highPrice": "3000000",
          "lowPrice": "0",
          "limit": 5,
          "preloaderList": [],
          "currency": "INR",
          "rid": 0
        }
      }
    };


    try {
      final response = await ApiService.commonPost('', data);


      if (response is Map<String, dynamic>) {
        final res = HotelSearchResponse.fromJson(response);
        if (res.data.arrayOfHotelList.isNotEmpty) {
          hotels.addAll(res.data.arrayOfHotelList);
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