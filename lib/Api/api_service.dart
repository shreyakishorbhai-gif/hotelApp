import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:travelhotelapp/Model/searchAuto.dart';
import '../Model/getPropertyModel.dart';
import '../Model/registerModel.dart';
import '../constant/api_constants.dart';
import '../Model/homemodel.dart';

class ApiService {
  static Future<String> registerDevice() async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'authtoken': authToken},
      body: jsonEncode({
        "action": "deviceRegister",
        "deviceRegister": {
          "deviceModel": "RMX3521",
          "deviceFingerprint":
              "realme/RMX3521/RE54E2L1:13/RKQ1.211119.001/S.f1bb32-7f7fa_1:user/release-keys",
          "deviceBrand": "realme",
          "deviceId": "RE54E2L1",
          "deviceName": "RMX3521_11_C.10",
          "deviceManufacturer": "realme",
          "deviceProduct": "RMX3521",
          "deviceSerialNumber": "unknown",
        },
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body);
      final registerModel = RegisterModel.fromJson(data);
      if (registerModel.status) {
        return registerModel.data.visitorToken;
      } else {
        throw Exception(registerModel.message);
      }
    } else {
      throw Exception('Device registration failed: ${response.statusCode}');
    }
  }

  static Future<List<Data2>> fetchPopularStays(String visitorToken) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {
        'authtoken': authToken,
        'visitortoken': visitorToken,
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        "action": "popularStay",
        "popularStay": {
          "limit": 10,
          "entityType": "Any",
          "filter": {
            "searchType": "byCity",
            "searchTypeInfo": {
              "country": "India",
              "state": "Jharkhand",
              "city": "Jamshedpur",
            },
          },
          "currency": "INR",
        },
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body);
      if (data['status'] == true) {
        final homeModel = HomeModel.fromJson(data);
        print("***********Home Page************");
        print(response.body);
        return homeModel.data;
      } else {
        throw Exception(data['message']);
      }
    } else {
      throw Exception('Popular Stay API failed: ${response.statusCode}');
    }
  }

  static Future<SearchAutoComplete> searchAutoComplete({
    required String visitorToken,
    required String inputText,
  }) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {
        'authtoken': authToken,
        'visitortoken': visitorToken,
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        "action": "searchAutoComplete",
        "searchAutoComplete": {
          "inputText": inputText,
          "searchType": ["byCity", "byState", "byCountry", "byPropertyName"],
          "limit": 10,
        },
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return SearchAutoComplete.fromJson(data);
    } else {
      throw Exception('Search API failed: ${response.statusCode}');
    }
  }

  static Future<Map<String, dynamic>> fetchSearchResultHotels({
    required String visitorToken,
    required String searchId,
    int limit = 5,
    int offset = 0,
    List<String> preloaderList = const [],
  }) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {
        'authtoken': authToken,
        'visitortoken': visitorToken,
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        "action": "getSearchResultListOfHotels",
        "getSearchResultListOfHotels": {
          "searchCriteria": {
            "checkIn": "2026-07-11",
            "checkOut": "2026-07-12",
            "rooms": 1,
            "adults": 2,
            "children": 0,
            "searchType": "hotelIdSearch",
            "searchQuery": [searchId],
            "accommodation": ["all", "hotel"],
            "arrayOfExcludedSearchType": ["street"],
            "highPrice": "3000000",
            "lowPrice": "0",
            "limit": limit,
            "preloaderList": preloaderList,
            "currency": "INR",
            "rid": 0,
          },
        },
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final Map<String, dynamic> data = jsonDecode(response.body);

      if (data['status'] == true) {
        final List<dynamic> hotelsRaw = data['data']?['arrayOfHotelList'] ?? [];
        final List<String> excludedHotels = List<String>.from(
          data['data']?['arrayOfExcludedHotels'] ?? [],
        );
        return {
          "hotels": hotelsRaw.map((json) => Data1.fromJson(json)).toList(),
          "excluded": excludedHotels,
        };
      } else {
        throw Exception(data['message']);
      }
    } else {
      throw Exception('Fetch Hotels API failed: ${response.statusCode}');
    }
  }
}
