class HotelSearchResponse {
  final bool status;
  final String message;
  final int responseCode;
  final DataModel data;

  HotelSearchResponse({
    required this.status,
    required this.message,
    required this.responseCode,
    required this.data,
  });

  factory HotelSearchResponse.fromJson(Map<String, dynamic> json) => HotelSearchResponse(
    status: json['status'] ?? false,
    message: json['message'] ?? '',
    responseCode: json['responseCode'] ?? 0,
    data: DataModel.fromJson(json['data']),
  );
}

class DataModel {
  final List<Hotel> arrayOfHotelList;
  final List<String> arrayOfExcludedHotels;
  final List<String> arrayOfExcludedSearchType;

  DataModel({
    required this.arrayOfHotelList,
    required this.arrayOfExcludedHotels,
    required this.arrayOfExcludedSearchType,
  });

  factory DataModel.fromJson(Map<String, dynamic> json) => DataModel(
    arrayOfHotelList:
        (json['arrayOfHotelList'] as List<dynamic>?)
            ?.map((e) => Hotel.fromJson(e))
            .toList() ??
        [],
    arrayOfExcludedHotels:
        (json['arrayOfExcludedHotels'] as List<dynamic>?)
            ?.map((e) => e.toString())
            .toList() ??
        [],
    arrayOfExcludedSearchType:
        (json['arrayOfExcludedSearchType'] as List<dynamic>?)
            ?.map((e) => e.toString())
            .toList() ??
        [],
  );
}


class Hotel {
  final String propertyCode;
  final String propertyName;
  final PropertyImage? propertyImage;
  final String propertyType;
  final double propertyStar;
  final PropertyPoliciesAndAmmenities? propertyPoliciesAndAmmenities;
  final PropertyAddress? propertyAddress;
  final String propertyUrl;
  final String roomName;
  final int numberOfAdults;
  final Price? markedPrice;
  final Price? propertyMaxPrice;
  final Price? propertyMinPrice;
  final List<AvailableDeal> availableDeals;
  final SubscriptionStatus? subscriptionStatus;
  final int propertyView;
  final bool isFavorite;
  final SimplPriceList? simplPriceList;
  final GoogleReview? googleReview;

  Hotel({
    required this.propertyCode,
    required this.propertyName,
    this.propertyImage,
    required this.propertyType,
    required this.propertyStar,
    this.propertyPoliciesAndAmmenities,
    this.propertyAddress,
    required this.propertyUrl,
    required this.roomName,
    required this.numberOfAdults,
    this.markedPrice,
    this.propertyMaxPrice,
    this.propertyMinPrice,
    required this.availableDeals,
    this.subscriptionStatus,
    required this.propertyView,
    required this.isFavorite,
    this.simplPriceList,
    this.googleReview,
  });

  factory Hotel.fromJson(Map<String, dynamic> json) => Hotel(
    propertyCode: json["propertyCode"] ?? '',
    propertyName: json["propertyName"] ?? '',
    propertyImage: json["propertyImage"] != null
        ? PropertyImage.fromJson(json["propertyImage"])
        : null,
    propertyType: json["propertytype"] ?? '',
    propertyStar: (json["propertyStar"] ?? 0).toDouble(),
    propertyPoliciesAndAmmenities:
    json["propertyPoliciesAndAmmenities"] != null
        ? PropertyPoliciesAndAmmenities.fromJson(
        json["propertyPoliciesAndAmmenities"])
        : null,
    propertyAddress: json["propertyAddress"] != null
        ? PropertyAddress.fromJson(json["propertyAddress"])
        : null,
    propertyUrl: json["propertyUrl"] ?? '',
    roomName: json["roomName"] ?? '',
    numberOfAdults: json["numberOfAdults"] ?? 0,
    markedPrice: json["markedPrice"] != null
        ? Price.fromJson(json["markedPrice"])
        : null,
    propertyMaxPrice: json["propertyMaxPrice"] != null
        ? Price.fromJson(json["propertyMaxPrice"])
        : null,
    propertyMinPrice: json["propertyMinPrice"] != null
        ? Price.fromJson(json["propertyMinPrice"])
        : null,
    availableDeals: json["availableDeals"] != null
        ? List<AvailableDeal>.from(
        json["availableDeals"].map((x) => AvailableDeal.fromJson(x)))
        : [],
    subscriptionStatus: json["subscriptionStatus"] != null
        ? SubscriptionStatus.fromJson(json["subscriptionStatus"])
        : null,
    propertyView: json["propertyView"] ?? 0,
    isFavorite: json["isFavorite"] ?? false,
    simplPriceList: json["simplPriceList"] != null
        ? SimplPriceList.fromJson(json["simplPriceList"])
        : null,
    googleReview: json["googleReview"] != null
        ? GoogleReview.fromJson(json["googleReview"])
        : null,
  );

  Map<String, dynamic> toJson() => {
    "propertyCode": propertyCode,
    "propertyName": propertyName,
    "propertyImage": propertyImage?.toJson(),
    "propertytype": propertyType,
    "propertyStar": propertyStar,
    "propertyPoliciesAndAmmenities":
    propertyPoliciesAndAmmenities?.toJson(),
    "propertyAddress": propertyAddress?.toJson(),
    "propertyUrl": propertyUrl,
    "roomName": roomName,
    "numberOfAdults": numberOfAdults,
    "markedPrice": markedPrice?.toJson(),
    "propertyMaxPrice": propertyMaxPrice?.toJson(),
    "propertyMinPrice": propertyMinPrice?.toJson(),
    "availableDeals":
    List<dynamic>.from(availableDeals.map((x) => x.toJson())),
    "subscriptionStatus": subscriptionStatus?.toJson(),
    "propertyView": propertyView,
    "isFavorite": isFavorite,
    "simplPriceList": simplPriceList?.toJson(),
    "googleReview": googleReview?.toJson(),
  };
}

class PropertyImage {
  final String fullUrl;
  final String location;
  final String imageName;

  PropertyImage({
    required this.fullUrl,
    required this.location,
    required this.imageName,
  });

  factory PropertyImage.fromJson(Map<String, dynamic> json) => PropertyImage(
    fullUrl: json["fullUrl"] ?? '',
    location: json["location"] ?? '',
    imageName: json["imageName"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "fullUrl": fullUrl,
    "location": location,
    "imageName": imageName,
  };
}

class PropertyPoliciesAndAmmenities {
  final bool present;
  final PolicyData? data;

  PropertyPoliciesAndAmmenities({
    required this.present,
    this.data,
  });

  factory PropertyPoliciesAndAmmenities.fromJson(Map<String, dynamic> json) =>
      PropertyPoliciesAndAmmenities(
        present: json["present"] ?? false,
        data: json["data"] != null ? PolicyData.fromJson(json["data"]) : null,
      );

  Map<String, dynamic> toJson() => {
    "present": present,
    "data": data?.toJson(),
  };
}

class PolicyData {
  final String? cancelPolicy;
  final String? refundPolicy;
  final String? childPolicy;
  final String? damagePolicy;
  final String? propertyRestriction;
  final bool petsAllowed;
  final bool coupleFriendly;
  final bool suitableForChildren;
  final bool bachularsAllowed;
  final bool freeWifi;
  final bool freeCancellation;
  final bool payAtHotel;
  final bool payNow;
  final String? lastUpdatedOn;

  PolicyData({
    this.cancelPolicy,
    this.refundPolicy,
    this.childPolicy,
    this.damagePolicy,
    this.propertyRestriction,
    required this.petsAllowed,
    required this.coupleFriendly,
    required this.suitableForChildren,
    required this.bachularsAllowed,
    required this.freeWifi,
    required this.freeCancellation,
    required this.payAtHotel,
    required this.payNow,
    this.lastUpdatedOn,
  });

  factory PolicyData.fromJson(Map<String, dynamic> json) => PolicyData(
    cancelPolicy: json["cancelPolicy"],
    refundPolicy: json["refundPolicy"],
    childPolicy: json["childPolicy"],
    damagePolicy: json["damagePolicy"],
    propertyRestriction: json["propertyRestriction"],
    petsAllowed: json["petsAllowed"] ?? false,
    coupleFriendly: json["coupleFriendly"] ?? false,
    suitableForChildren: json["suitableForChildren"] ?? false,
    bachularsAllowed: json["bachularsAllowed"] ?? false,
    freeWifi: json["freeWifi"] ?? false,
    freeCancellation: json["freeCancellation"] ?? false,
    payAtHotel: json["payAtHotel"] ?? false,
    payNow: json["payNow"] ?? false,
    lastUpdatedOn: json["lastUpdatedOn"],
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
    "lastUpdatedOn": lastUpdatedOn,
  };
}

class PropertyAddress {
  final String street;
  final String city;
  final String state;
  final String country;
  final String zipcode;
  final String mapAddress;
  final double latitude;
  final double longitude;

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

  factory PropertyAddress.fromJson(Map<String, dynamic> json) => PropertyAddress(
    street: json["street"] ?? '',
    city: json["city"] ?? '',
    state: json["state"] ?? '',
    country: json["country"] ?? '',
    zipcode: json["zipcode"] ?? '',
    mapAddress: json["mapAddress"] ?? '',
    latitude: (json["latitude"] ?? 0).toDouble(),
    longitude: (json["longitude"] ?? 0).toDouble(),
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

  factory Price.fromJson(Map<String, dynamic> json) => Price(
    amount: (json["amount"] ?? 0).toDouble(),
    displayAmount: json["displayAmount"] ?? '',
    currencyAmount: json["currencyAmount"] ?? '',
    currencySymbol: json["currencySymbol"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "amount": amount,
    "displayAmount": displayAmount,
    "currencyAmount": currencyAmount,
    "currencySymbol": currencySymbol,
  };
}

class AvailableDeal {
  final String headerName;
  final String websiteUrl;
  final String dealType;
  final Price price;

  AvailableDeal({
    required this.headerName,
    required this.websiteUrl,
    required this.dealType,
    required this.price,
  });

  factory AvailableDeal.fromJson(Map<String, dynamic> json) => AvailableDeal(
    headerName: json["headerName"] ?? '',
    websiteUrl: json["websiteUrl"] ?? '',
    dealType: json["dealType"] ?? '',
    price: Price.fromJson(json["price"]),
  );

  Map<String, dynamic> toJson() => {
    "headerName": headerName,
    "websiteUrl": websiteUrl,
    "dealType": dealType,
    "price": price.toJson(),
  };
}

class SubscriptionStatus {
  final bool status;

  SubscriptionStatus({required this.status});

  factory SubscriptionStatus.fromJson(Map<String, dynamic> json) =>
      SubscriptionStatus(status: json["status"] ?? false);

  Map<String, dynamic> toJson() => {"status": status};
}

class SimplPriceList {
  final Price simplPrice;
  final double originalPrice;

  SimplPriceList({
    required this.simplPrice,
    required this.originalPrice,
  });

  factory SimplPriceList.fromJson(Map<String, dynamic> json) => SimplPriceList(
    simplPrice: Price.fromJson(json["simplPrice"]),
    originalPrice: (json["originalPrice"] ?? 0).toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "simplPrice": simplPrice.toJson(),
    "originalPrice": originalPrice,
  };
}

class GoogleReview {
  final bool reviewPresent;
  final ReviewData? data;

  GoogleReview({
    required this.reviewPresent,
    this.data,
  });

  factory GoogleReview.fromJson(Map<String, dynamic> json) => GoogleReview(
    reviewPresent: json["reviewPresent"] ?? false,
    data: json["data"] != null ? ReviewData.fromJson(json["data"]) : null,
  );

  Map<String, dynamic> toJson() => {
    "reviewPresent": reviewPresent,
    "data": data?.toJson(),
  };
}

class ReviewData {
  final double overallRating;
  final int totalUserRating;
  final int withoutDecimal;

  ReviewData({
    required this.overallRating,
    required this.totalUserRating,
    required this.withoutDecimal,
  });

  factory ReviewData.fromJson(Map<String, dynamic> json) => ReviewData(
    overallRating: (json["overallRating"] ?? 0).toDouble(),
    totalUserRating: json["totalUserRating"] ?? 0,
    withoutDecimal: json["withoutDecimal"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "overallRating": overallRating,
    "totalUserRating": totalUserRating,
    "withoutDecimal": withoutDecimal,
  };
}



