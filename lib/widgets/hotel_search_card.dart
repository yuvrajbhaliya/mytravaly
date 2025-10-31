import 'package:flutter/material.dart';

import '../models/search_result_model.dart';

class HotelSearchCard extends StatelessWidget {
  final Hotel hotel;
  const HotelSearchCard({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.network(
                hotel.propertyImage!.fullUrl,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      hotel.propertyName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          size: 12,
                          color: Colors.black.withValues(
                            alpha: 0.6,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            hotel.propertyAddress?.city ?? '',
                            style: TextStyle(
                              color: Colors.black.withValues(
                                alpha: 0.7,
                              ),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 8,
                          child: ListView.builder(
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            //physics: NeverScrollableScrollPhysics(),
                            itemCount: hotel.propertyStar.toInt(),
                            itemBuilder: (c, i) {
                              return Icon(
                                Icons.star,
                                size: 12,
                                color: Colors.indigo,
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                    if (hotel.googleReview != null &&
                        hotel.googleReview!.reviewPresent)
                      Row(
                        children: [
                          const Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: 15,
                          ),
                          Text(
                            '${hotel.googleReview?.data?.overallRating ?? 0.0}',
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(width: 4),
                          Text(
                            '${hotel.googleReview?.data?.totalUserRating ?? 0.0} reviews',
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          hotel.markedPrice?.displayAmount ?? '',
                          style: TextStyle(
                            color: Colors.black.withValues(
                              alpha: 0.6,
                            ),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.lineThrough,
                            decorationThickness: 0.7,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text(
                          hotel.markedPrice?.displayAmount ?? '',
                          style: const TextStyle(
                            color: Colors.green,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
