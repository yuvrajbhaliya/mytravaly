import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart'; // add in pubspec.yaml

class AmenityIconsRow extends StatelessWidget {
  final Map<String, bool> amenities;

  const AmenityIconsRow({super.key, required this.amenities});

  @override
  Widget build(BuildContext context) {
    final iconMap = {
      "Wi-Fi": FontAwesomeIcons.wifi,
      "Pets": FontAwesomeIcons.dog,
      "Couples": FontAwesomeIcons.heart,
      "Children": FontAwesomeIcons.child,
      "Pay Now": FontAwesomeIcons.creditCard,
      "Pay at Hotel": FontAwesomeIcons.moneyBill,
      "Free Cancellation": FontAwesomeIcons.circleCheck,
    };

    final activeAmenities = amenities.entries.where((e) => e.value).toList();

    return Wrap(
      spacing: 10,
      runSpacing: 6,
      children: activeAmenities.map((entry) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              iconMap[entry.key] ?? Icons.circle,
              color: Colors.teal,
              size: 16,
            ),
            const SizedBox(width: 4),
            Text(entry.key, style: const TextStyle(fontSize: 10)),
          ],
        );
      }).toList(),
    );
  }
}
