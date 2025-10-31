class SearchAutoComplete {
  bool status;
  String message;
  int responseCode;
  Data data;

  SearchAutoComplete({
    required this.status,
    required this.message,
    required this.responseCode,
    required this.data,
  });

  factory SearchAutoComplete.fromJson(Map<String, dynamic> json) {
    return SearchAutoComplete(
      status: json['status'],
      message: json['message'],
      responseCode: json['responseCode'],
      data: Data.fromJson(json['data']),
    );
  }
}

class Data {
  bool present;
  int totalNumberOfResult;
  AutoCompleteList autoCompleteList;

  Data({
    required this.present,
    required this.totalNumberOfResult,
    required this.autoCompleteList,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      present: json['present'] ?? false,
      totalNumberOfResult: json['totalNumberOfResult'] ?? 0,
      autoCompleteList: AutoCompleteList.fromJson(json['autoCompleteList']),
    );
  }
}

class AutoCompleteList {
  ByPropertyName byPropertyName;
  By byStreet;
  By byCity;
  By byState;
  ByCountry byCountry;

  AutoCompleteList({
    required this.byPropertyName,
    required this.byStreet,
    required this.byCity,
    required this.byState,
    required this.byCountry,
  });

  factory AutoCompleteList.fromJson(Map<String, dynamic> json) {
    return AutoCompleteList(
      byPropertyName: ByPropertyName.fromJson(json['byPropertyName']),
      byStreet: By.fromJson(json['byStreet']),
      byCity: By.fromJson(json['byCity']),
      byState: By.fromJson(json['byState']),
      byCountry: ByCountry.fromJson(json['byCountry']),
    );
  }
}

class By {
  bool present;
  List<ByCityListOfResult> listOfResult;
  int numberOfResult;

  By({
    required this.present,
    required this.listOfResult,
    required this.numberOfResult,
  });

  factory By.fromJson(Map<String, dynamic> json) {
    return By(
      present: json['present'] ?? false,
      listOfResult: (json['listOfResult'] as List? ?? [])
          .map((e) => ByCityListOfResult.fromJson(e))
          .toList(),
      numberOfResult: json['numberOfResult'] ?? 0,
    );
  }
}

class ByCityListOfResult {
  String valueToDisplay;
  PurpleAddress address;
  SearchArray searchArray;

  ByCityListOfResult({
    required this.valueToDisplay,
    required this.address,
    required this.searchArray,
  });

  factory ByCityListOfResult.fromJson(Map<String, dynamic> json) {
    return ByCityListOfResult(
      valueToDisplay: json['valueToDisplay'] ?? "",
      address: PurpleAddress.fromJson(json['address'] ?? {}),
      searchArray: SearchArray.fromJson(json['searchArray'] ?? {}),
    );
  }
}

class PurpleAddress {
  String city;
  String state;
  String country;
  String street;

  PurpleAddress({
    required this.city,
    required this.state,
    required this.country,
    required this.street,
  });

  factory PurpleAddress.fromJson(Map<String, dynamic> json) {
    return PurpleAddress(
      city: json['city'] ?? "",
      state: json['state'] ?? "",
      country: json['country'] ?? "",
      street: json['street'] ?? "",
    );
  }
}

class SearchArray {
  String type;
  List<String> query;

  SearchArray({required this.type, required this.query});

  factory SearchArray.fromJson(Map<String, dynamic> json) {
    return SearchArray(
      type: json['type'] ?? "",
      query: List<String>.from(json['query'] ?? []),
    );
  }
}

class ByCountry {
  bool present;
  List<ByCountryListOfResult> listOfResult;
  int numberOfResult;

  ByCountry({
    required this.present,
    required this.listOfResult,
    required this.numberOfResult,
  });

  factory ByCountry.fromJson(Map<String, dynamic> json) {
    return ByCountry(
      present: json['present'] ?? false,
      listOfResult: (json['listOfResult'] as List? ?? [])
          .map((e) => ByCountryListOfResult.fromJson(e))
          .toList(),
      numberOfResult: json['numberOfResult'] ?? 0,
    );
  }
}

class ByCountryListOfResult {
  String valueToDisplay;
  FluffyAddress address;
  SearchArray searchArray;

  ByCountryListOfResult({
    required this.valueToDisplay,
    required this.address,
    required this.searchArray,
  });

  factory ByCountryListOfResult.fromJson(Map<String, dynamic> json) {
    return ByCountryListOfResult(
      valueToDisplay: json['valueToDisplay'] ?? "",
      address: FluffyAddress.fromJson(json['address'] ?? {}),
      searchArray: SearchArray.fromJson(json['searchArray'] ?? {}),
    );
  }
}

class FluffyAddress {
  String country;

  FluffyAddress({required this.country});

  factory FluffyAddress.fromJson(Map<String, dynamic> json) {
    return FluffyAddress(country: json['country'] ?? "");
  }
}

class ByPropertyName {
  bool present;
  List<ByPropertyNameListOfResult> listOfResult;
  int numberOfResult;

  ByPropertyName({
    required this.present,
    required this.listOfResult,
    required this.numberOfResult,
  });

  factory ByPropertyName.fromJson(Map<String, dynamic> json) {
    return ByPropertyName(
      present: json['present'] ?? false,
      listOfResult: (json['listOfResult'] as List? ?? [])
          .map((e) => ByPropertyNameListOfResult.fromJson(e))
          .toList(),
      numberOfResult: json['numberOfResult'] ?? 0,
    );
  }
}

class ByPropertyNameListOfResult {
  String valueToDisplay;
  String propertyName;
  TentacledAddress address;
  SearchArray searchArray;
  String hotelId;

  ByPropertyNameListOfResult({
    required this.valueToDisplay,
    required this.propertyName,
    required this.address,
    required this.searchArray,
    required this.hotelId,
  });

  factory ByPropertyNameListOfResult.fromJson(Map<String, dynamic> json) {
    return ByPropertyNameListOfResult(
      valueToDisplay: json['valueToDisplay'] ?? "",
      propertyName: json['propertyName'] ?? "",
      address: TentacledAddress.fromJson(json['address'] ?? {}),
      searchArray: SearchArray.fromJson(json['searchArray'] ?? {}),
      hotelId: json['hotelId'] ?? "",
    );
  }
}

class TentacledAddress {
  String city;
  String state;

  TentacledAddress({required this.city, required this.state});

  factory TentacledAddress.fromJson(Map<String, dynamic> json) {
    return TentacledAddress(
      city: json['city'] ?? "",
      state: json['state'] ?? "",
    );
  }
}
