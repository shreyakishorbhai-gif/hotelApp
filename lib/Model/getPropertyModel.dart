class GetPropertyModel {
  final bool status;
  final String message;
  final int responseCode;
  final List<Data1> data;

  GetPropertyModel({
    required this.status,
    required this.message,
    required this.responseCode,
    required this.data,
  });

  factory GetPropertyModel.fromJson(Map<String, dynamic> json) {
    return GetPropertyModel(
      status: json['status'],
      message: json['message'],
      responseCode: json['responseCode'],
      data: List<Data1>.from(
        (json['data'] as List).map((x) => Data1.fromJson(x)),
      ),
    );
  }
}

class Data1 {
  final String propertyCode;
  final String propertyName;
  final List<String> images;
  final Address? address;
  final int? propertyStar;
  final String? roomName;
  final Price? markedPrice;
  final Price? propertyMinPrice;
  final Price? propertyMaxPrice;
  final List<Deal> availableDeals;
  final GoogleReview? googleReview;
  final String? propertyUrl;

  Data1({
    required this.propertyCode,
    required this.propertyName,
    required this.images,
    this.address,
    this.propertyStar,
    this.roomName,
    this.markedPrice,
    this.propertyMinPrice,
    this.propertyMaxPrice,
    required this.availableDeals,
    this.googleReview,
    this.propertyUrl,
  });

  factory Data1.fromJson(Map<String, dynamic> json) {
    List<String> imageList = [];

    if (json['propertyImage'] != null) {
      final imageData = json['propertyImage'];

      if (imageData is List) {
        for (var img in imageData) {
          if (img is Map<String, dynamic>) {
            if (img['status'] != 404 && img['fullUrl'] != null) {
              imageList.add(img['fullUrl']);
            }
          }
        }
      } else if (imageData is Map<String, dynamic>) {
        if (imageData['status'] != 404 && imageData['fullUrl'] != null) {
          imageList.add(imageData['fullUrl']);
        }
      }
    }

    return Data1(
      propertyCode: json['propertyCode'] ?? '',
      propertyName:
          json['propertyName'] ?? json['hotelName'] ?? 'Unnamed Hotel',
      images: imageList,
      address: json['propertyAddress'] != null
          ? Address.fromJson(json['propertyAddress'])
          : null,
      propertyStar: json['propertyStar'],
      roomName: json['roomName'],
      markedPrice: json['markedPrice'] != null
          ? Price.fromJson(json['markedPrice'])
          : null,
      propertyMinPrice: json['propertyMinPrice'] != null
          ? Price.fromJson(json['propertyMinPrice'])
          : null,
      propertyMaxPrice: json['propertyMaxPrice'] != null
          ? Price.fromJson(json['propertyMaxPrice'])
          : null,
      availableDeals: json['availableDeals'] != null
          ? List<Deal>.from(json['availableDeals'].map((x) => Deal.fromJson(x)))
          : [],
      googleReview: json['googleReview'] != null
          ? GoogleReview.fromJson(json['googleReview'])
          : null,
      propertyUrl: json['propertyUrl'],
    );
  }
}

class Address {
  final String? street;
  final String? city;
  final String? state;
  final String? country;
  final String? zipcode;
  final double? latitude;
  final double? longitude;

  Address({
    this.street,
    this.city,
    this.state,
    this.country,
    this.zipcode,
    this.latitude,
    this.longitude,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      street: json['street'],
      city: json['city'],
      state: json['state'],
      country: json['country'],
      zipcode: json['zipcode'],
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
    );
  }
}

class Price {
  final double amount;
  final String displayAmount;
  final String currencyAmount;
  final String currencySymbol;

  Price({
    required this.amount,
    required this.displayAmount,
    required this.currencyAmount,
    required this.currencySymbol,
  });

  factory Price.fromJson(Map<String, dynamic> json) {
    return Price(
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      displayAmount: json['displayAmount'] ?? '',
      currencyAmount: json['currencyAmount'] ?? '',
      currencySymbol: json['currencySymbol'] ?? '',
    );
  }
}

class Deal {
  final String headerName;
  final String websiteUrl;
  final String dealType;
  final Price price;

  Deal({
    required this.headerName,
    required this.websiteUrl,
    required this.dealType,
    required this.price,
  });

  factory Deal.fromJson(Map<String, dynamic> json) {
    return Deal(
      headerName: json['headerName'] ?? '',
      websiteUrl: json['websiteUrl'] ?? '',
      dealType: json['dealType'] ?? '',
      price: Price.fromJson(json['price']),
    );
  }
}

class GoogleReview {
  final bool reviewPresent;
  final ReviewData? data;

  GoogleReview({required this.reviewPresent, this.data});

  factory GoogleReview.fromJson(Map<String, dynamic> json) {
    return GoogleReview(
      reviewPresent: json['reviewPresent'] ?? false,
      data: json['data'] != null ? ReviewData.fromJson(json['data']) : null,
    );
  }
}

class ReviewData {
  final double overallRating;
  final int totalUserRating;
  final int? withoutDecimal;

  ReviewData({
    required this.overallRating,
    required this.totalUserRating,
    this.withoutDecimal,
  });

  factory ReviewData.fromJson(Map<String, dynamic> json) {
    return ReviewData(
      overallRating: (json['overallRating'] as num?)?.toDouble() ?? 0.0,
      totalUserRating: json['totalUserRating'] ?? 0,
      withoutDecimal: json['withoutDecimal'],
    );
  }
}
