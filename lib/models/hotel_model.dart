class HotelResponse {
  final bool status;
  final String message;
  final int responseCode;
  final List<Hotel> data;

  HotelResponse({
    required this.status,
    required this.message,
    required this.responseCode,
    required this.data,
  });

  factory HotelResponse.fromJson(Map<String, dynamic> json) => HotelResponse(
    status: json['status'] ?? false,
    message: json['message'] ?? '',
    responseCode: json['responseCode'] ?? 0,
    data: (json['data'] as List<dynamic>?)
        ?.map((e) => Hotel.fromJson(e))
        .toList() ??
        [],
  );
}


class Hotel {
  final String propertyName;
  final int propertyStar;
  final String propertyImage;
  final String propertyCode;
  final String propertyType;
  final Price markedPrice;
  final Price staticPrice;
  final GoogleReview? googleReview;
  final PropertyAddress propertyAddress;
  final PropertyPoliciesAndAmenities? policies;


  Hotel({
    required this.propertyName,
    required this.propertyStar,
    required this.propertyImage,
    required this.propertyCode,
    required this.propertyType,
    required this.markedPrice,
    required this.staticPrice,
    required this.propertyAddress,
    this.googleReview,
    this.policies
  });

  factory Hotel.fromJson(Map<String, dynamic> json) => Hotel(
    propertyName: json['propertyName'] ?? '',
    propertyStar: json['propertyStar'] ?? 0,
    propertyImage: json['propertyImage'] ?? '',
    propertyCode: json['propertyCode'] ?? '',
    propertyType: json['propertyType'] ?? '',
    markedPrice: Price.fromJson(json['markedPrice']),
    staticPrice: Price.fromJson(json['staticPrice']),
    googleReview: json['googleReview'] != null
        ? GoogleReview.fromJson(json['googleReview'])
        : null,
    propertyAddress: PropertyAddress.fromJson(json['propertyAddress']),
    policies: json['propertyPoliciesAndAmmenities'] != null
        ? PropertyPoliciesAndAmenities.fromJson(
        json['propertyPoliciesAndAmmenities']['data'] ?? {})
        : null,
  );

  Map<String, bool> get amenities => {
    "Wi-Fi": policies?.freeWifi ?? false,
    "Pets": policies?.petsAllowed ?? false,
    "Couples": policies?.coupleFriendly ?? false,
    "Children": policies?.suitableForChildren ?? false,
    "Pay Now": policies?.payNow ?? false,
    "Pay at Hotel": policies?.payAtHotel ?? false,
    "Free Cancellation": policies?.freeCancellation ?? false,
  };

}

class Price {
  final double amount;
  final String displayAmount;

  Price({
    required this.amount,
    required this.displayAmount,
  });

  factory Price.fromJson(Map<String, dynamic> json) => Price(
    amount: (json['amount'] ?? 0).toDouble(),
    displayAmount: json['displayAmount'] ?? '',
  );
}

class GoogleReview {
  final bool reviewPresent;
  final double? overallRating;
  final int? totalUserRating;

  GoogleReview({
    required this.reviewPresent,
    this.overallRating,
    this.totalUserRating,
  });

  factory GoogleReview.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    return GoogleReview(
      reviewPresent: json['reviewPresent'] ?? false,
      overallRating: data?['overallRating']?.toDouble(),
      totalUserRating: data?['totalUserRating'],
    );
  }
}

class PropertyAddress {
  final String city;
  final String state;
  final String country;
  final double latitude;
  final double longitude;
  final String street;

  PropertyAddress({
    required this.city,
    required this.state,
    required this.country,
    required this.latitude,
    required this.longitude,
    required this.street,
  });

  factory PropertyAddress.fromJson(Map<String, dynamic> json) => PropertyAddress(
    city: json['city'] ?? '',
    state: json['state'] ?? '',
    country: json['country'] ?? '',
    latitude: (json['latitude'] ?? 0).toDouble(),
    longitude: (json['longitude'] ?? 0).toDouble(),
    street: json['street'] ?? '',
  );
}

class PropertyPoliciesAndAmenities {
  final bool freeWifi;
  final bool petsAllowed;
  final bool coupleFriendly;
  final bool suitableForChildren;
  final bool payAtHotel;
  final bool payNow;
  final bool freeCancellation;

  PropertyPoliciesAndAmenities({
    required this.freeWifi,
    required this.petsAllowed,
    required this.coupleFriendly,
    required this.suitableForChildren,
    required this.payAtHotel,
    required this.payNow,
    required this.freeCancellation,
  });

  factory PropertyPoliciesAndAmenities.fromJson(Map<String, dynamic> json) =>
      PropertyPoliciesAndAmenities(
        freeWifi: json['freeWifi'] ?? false,
        petsAllowed: json['petsAllowed'] ?? false,
        coupleFriendly: json['coupleFriendly'] ?? false,
        suitableForChildren: json['suitableForChildren'] ?? false,
        payAtHotel: json['payAtHotel'] ?? false,
        payNow: json['payNow'] ?? false,
        freeCancellation: json['freeCancellation'] ?? false,
      );
}
