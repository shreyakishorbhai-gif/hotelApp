import 'dart:convert';

class HomeModel {
  bool status;
  String message;
  int responseCode;
  List<Data2> data;

  HomeModel({
    required this.status,
    required this.message,
    required this.responseCode,
    required this.data,
  });

  factory HomeModel.fromJson(Map<String, dynamic> json) => HomeModel(
    status: json["status"] ?? false,
    message: json["message"] ?? "",
    responseCode: json["responseCode"] ?? 0,
    data: json["data"] == null
        ? []
        : List<Data2>.from(json["data"].map((x) => Data2.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "responseCode": responseCode,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Data2 {
  String propertyName;
  int propertyStar;
  String propertyImage;
  String propertyCode;
  String propertyType;
  PropertyPoliciesAndAmmenities propertyPoliciesAndAmmenities;
  Price markedPrice;
  Price staticPrice;
  GoogleReview googleReview;
  String propertyUrl;
  PropertyAddress propertyAddress;

  Data2({
    required this.propertyName,
    required this.propertyStar,
    required this.propertyImage,
    required this.propertyCode,
    required this.propertyType,
    required this.propertyPoliciesAndAmmenities,
    required this.markedPrice,
    required this.staticPrice,
    required this.googleReview,
    required this.propertyUrl,
    required this.propertyAddress,
  });

  factory Data2.fromJson(Map<String, dynamic> json) => Data2(
    propertyName: json["propertyName"] ?? "",
    propertyStar: json["propertyStar"] ?? 0,
    propertyImage: json["propertyImage"] ?? "",
    propertyCode: json["propertyCode"] ?? "",
    propertyType: json["propertyType"] ?? "",
    propertyPoliciesAndAmmenities: json["propertyPoliciesAndAmmenities"] != null
        ? PropertyPoliciesAndAmmenities.fromJson(
            json["propertyPoliciesAndAmmenities"],
          )
        : PropertyPoliciesAndAmmenities(
            present: false,
            data: PropertyPoliciesAndAmmenitiesData.empty(),
          ),
    markedPrice: json["markedPrice"] != null
        ? Price.fromJson(json["markedPrice"])
        : Price.empty(),
    staticPrice: json["staticPrice"] != null
        ? Price.fromJson(json["staticPrice"])
        : Price.empty(),
    googleReview: json["googleReview"] != null
        ? GoogleReview.fromJson(json["googleReview"])
        : GoogleReview.empty(),
    propertyUrl: json["propertyUrl"] ?? "",
    propertyAddress: json["propertyAddress"] != null
        ? PropertyAddress.fromJson(json["propertyAddress"])
        : PropertyAddress.empty(),
  );

  Map<String, dynamic> toJson() => {
    "propertyName": propertyName,
    "propertyStar": propertyStar,
    "propertyImage": propertyImage,
    "propertyCode": propertyCode,
    "propertyType": propertyType,
    "propertyPoliciesAndAmmenities": propertyPoliciesAndAmmenities.toJson(),
    "markedPrice": markedPrice.toJson(),
    "staticPrice": staticPrice.toJson(),
    "googleReview": googleReview.toJson(),
    "propertyUrl": propertyUrl,
    "propertyAddress": propertyAddress.toJson(),
  };
}

class GoogleReview {
  bool reviewPresent;
  GoogleReviewData data;

  GoogleReview({required this.reviewPresent, required this.data});

  factory GoogleReview.fromJson(Map<String, dynamic> json) => GoogleReview(
    reviewPresent: json["reviewPresent"] ?? false,
    data: json["data"] != null
        ? GoogleReviewData.fromJson(json["data"])
        : GoogleReviewData.empty(),
  );

  factory GoogleReview.empty() =>
      GoogleReview(reviewPresent: false, data: GoogleReviewData.empty());

  Map<String, dynamic> toJson() => {
    "reviewPresent": reviewPresent,
    "data": data.toJson(),
  };
}

class GoogleReviewData {
  double overallRating;
  int totalUserRating;
  int withoutDecimal;

  GoogleReviewData({
    required this.overallRating,
    required this.totalUserRating,
    required this.withoutDecimal,
  });

  factory GoogleReviewData.fromJson(Map<String, dynamic> json) =>
      GoogleReviewData(
        overallRating: (json["overallRating"] ?? 0).toDouble(),
        totalUserRating: json["totalUserRating"] ?? 0,
        withoutDecimal: json["withoutDecimal"] ?? 0,
      );

  factory GoogleReviewData.empty() =>
      GoogleReviewData(overallRating: 0, totalUserRating: 0, withoutDecimal: 0);

  Map<String, dynamic> toJson() => {
    "overallRating": overallRating,
    "totalUserRating": totalUserRating,
    "withoutDecimal": withoutDecimal,
  };
}

class Price {
  double amount;
  String displayAmount;
  String currencyAmount;
  String currencySymbol;

  Price({
    required this.amount,
    required this.displayAmount,
    required this.currencyAmount,
    required this.currencySymbol,
  });

  factory Price.fromJson(Map<String, dynamic> json) => Price(
    amount: (json["amount"] ?? 0).toDouble(),
    displayAmount: json["displayAmount"] ?? "",
    currencyAmount: json["currencyAmount"] ?? "",
    currencySymbol: json["currencySymbol"] ?? "",
  );

  factory Price.empty() => Price(
    amount: 0,
    displayAmount: "",
    currencyAmount: "",
    currencySymbol: "",
  );

  Map<String, dynamic> toJson() => {
    "amount": amount,
    "displayAmount": displayAmount,
    "currencyAmount": currencyAmount,
    "currencySymbol": currencySymbol,
  };
}

class PropertyAddress {
  String street;
  String city;
  String state;
  String country;
  String zipcode;
  String mapAddress;
  double latitude;
  double longitude;

  PropertyAddress({
    required this.street,
    required this.city,
    required this.state,
    required this.country,
    required this.zipcode,
    required this.mapAddress,
    required this.latitude,
    required this.longitude,
  });

  factory PropertyAddress.fromJson(Map<String, dynamic> json) =>
      PropertyAddress(
        street: json["street"] ?? "",
        city: json["city"] ?? "",
        state: json["state"] ?? "",
        country: json["country"] ?? "",
        zipcode: json["zipcode"] ?? "",
        mapAddress: json["mapAddress"] ?? "",
        latitude: (json["latitude"] ?? 0).toDouble(),
        longitude: (json["longitude"] ?? 0).toDouble(),
      );

  factory PropertyAddress.empty() => PropertyAddress(
    street: "",
    city: "",
    state: "",
    country: "",
    zipcode: "",
    mapAddress: "",
    latitude: 0,
    longitude: 0,
  );

  Map<String, dynamic> toJson() => {
    "street": street,
    "city": city,
    "state": state,
    "country": country,
    "zipcode": zipcode,
    "mapAddress": mapAddress,
    "latitude": latitude,
    "longitude": longitude,
  };
}

class PropertyPoliciesAndAmmenities {
  bool present;
  PropertyPoliciesAndAmmenitiesData data;

  PropertyPoliciesAndAmmenities({required this.present, required this.data});

  factory PropertyPoliciesAndAmmenities.fromJson(Map<String, dynamic> json) =>
      PropertyPoliciesAndAmmenities(
        present: json["present"] ?? false,
        data: json["data"] != null
            ? PropertyPoliciesAndAmmenitiesData.fromJson(json["data"])
            : PropertyPoliciesAndAmmenitiesData.empty(),
      );

  Map<String, dynamic> toJson() => {"present": present, "data": data.toJson()};
}

class PropertyPoliciesAndAmmenitiesData {
  String cancelPolicy;
  String refundPolicy;
  String childPolicy;
  String damagePolicy;
  String propertyRestriction;
  bool petsAllowed;
  bool coupleFriendly;
  bool suitableForChildren;
  bool bachularsAllowed;
  bool freeWifi;
  bool freeCancellation;
  bool payAtHotel;
  bool payNow;
  DateTime lastUpdatedOn;

  PropertyPoliciesAndAmmenitiesData({
    required this.cancelPolicy,
    required this.refundPolicy,
    required this.childPolicy,
    required this.damagePolicy,
    required this.propertyRestriction,
    required this.petsAllowed,
    required this.coupleFriendly,
    required this.suitableForChildren,
    required this.bachularsAllowed,
    required this.freeWifi,
    required this.freeCancellation,
    required this.payAtHotel,
    required this.payNow,
    required this.lastUpdatedOn,
  });

  factory PropertyPoliciesAndAmmenitiesData.fromJson(
    Map<String, dynamic> json,
  ) => PropertyPoliciesAndAmmenitiesData(
    cancelPolicy: json["cancelPolicy"] ?? "",
    refundPolicy: json["refundPolicy"] ?? "",
    childPolicy: json["childPolicy"] ?? "",
    damagePolicy: json["damagePolicy"] ?? "",
    propertyRestriction: json["propertyRestriction"] ?? "",
    petsAllowed: json["petsAllowed"] ?? false,
    coupleFriendly: json["coupleFriendly"] ?? false,
    suitableForChildren: json["suitableForChildren"] ?? false,
    bachularsAllowed: json["bachularsAllowed"] ?? false,
    freeWifi: json["freeWifi"] ?? false,
    freeCancellation: json["freeCancellation"] ?? false,
    payAtHotel: json["payAtHotel"] ?? false,
    payNow: json["payNow"] ?? false,
    lastUpdatedOn: json["lastUpdatedOn"] != null
        ? DateTime.tryParse(json["lastUpdatedOn"]) ?? DateTime.now()
        : DateTime.now(),
  );

  factory PropertyPoliciesAndAmmenitiesData.empty() =>
      PropertyPoliciesAndAmmenitiesData(
        cancelPolicy: "",
        refundPolicy: "",
        childPolicy: "",
        damagePolicy: "",
        propertyRestriction: "",
        petsAllowed: false,
        coupleFriendly: false,
        suitableForChildren: false,
        bachularsAllowed: false,
        freeWifi: false,
        freeCancellation: false,
        payAtHotel: false,
        payNow: false,
        lastUpdatedOn: DateTime.now(),
      );

  Map<String, dynamic> toJson() => {
    "cancelPolicy": cancelPolicy,
    "refundPolicy": refundPolicy,
    "childPolicy": childPolicy,
    "damagePolicy": damagePolicy,
    "propertyRestriction": propertyRestriction,
    "petsAllowed": petsAllowed,
    "coupleFriendly": coupleFriendly,
    "suitableForChildren": suitableForChildren,
    "bachularsAllowed": bachularsAllowed,
    "freeWifi": freeWifi,
    "freeCancellation": freeCancellation,
    "payAtHotel": payAtHotel,
    "payNow": payNow,
    "lastUpdatedOn": lastUpdatedOn.toIso8601String(),
  };
}
