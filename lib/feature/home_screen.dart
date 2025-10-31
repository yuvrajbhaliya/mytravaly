import 'package:flutter/material.dart';
import 'package:mytravaly/feature/search_screen.dart';
import 'package:mytravaly/feature/sign_in_screen.dart';
import 'package:mytravaly/providers/auth_provider.dart';
import 'package:mytravaly/widgets/hotel_card.dart';
import 'package:provider/provider.dart';

import '../providers/hotel_provider.dart';

class HotelScreen extends StatefulWidget {
  const HotelScreen({super.key});

  @override
  State<HotelScreen> createState() => _HotelListScreenState();
}

class _HotelListScreenState extends State<HotelScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<HotelProvider>(context, listen: false);
    provider.fetchHotels();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        provider.fetchHotels();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context, listen: true);
    return Scaffold(
      appBar: AppBar(
        title: Text('Hello, ${auth.user?.displayName ?? ''}'),
        actions: [
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SearchScreen()),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(30),
                // Circular shape
                border: Border.all(
                  color: Colors.black.withOpacity(0.15), // Outline color
                  width: 1, // Outline width
                ),
              ),
              child: Icon(Icons.search, color: Colors.red, size: 22, weight: 1),
            ),
          ),
          SizedBox(width:8),
          InkWell(
            onTap: () {
              auth.signOut();
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SignInScreen()),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(30),
                // Circular shape
                border: Border.all(
                  color: Colors.black.withOpacity(0.15), // Outline color
                  width: 1, // Outline width
                ),
              ),
              child: Icon(Icons.logout, color: Colors.red, size: 22, weight: 1),
            ),
          ),
          SizedBox(width: 6),
        ],
      ),
      body: Consumer<HotelProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading && provider.hotels.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return RefreshIndicator(
            onRefresh: () => provider.fetchHotels(refresh: true),
            child: ListView.builder(
              controller: _scrollController,
              itemCount: provider.hotels.length + (provider.hasMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == provider.hotels.length) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                final hotel = provider.hotels[index];
                return HotelCard(hotel: hotel);
              },
            ),
          );
        },
      ),
    );
  }
}
