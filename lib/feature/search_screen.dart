import 'package:flutter/material.dart';
import 'package:mytravaly/providers/search_provider.dart';
import 'package:mytravaly/widgets/hotel_search_card.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<StatefulWidget> createState() => SearchScreenState();
}

class SearchScreenState extends State<SearchScreen> {
  TextEditingController controller = TextEditingController();

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<SearchProvider>(context, listen: false);
    provider.listApiCall();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        provider.listApiCall();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SearchProvider>(context, listen: true);
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30.0),
              // Circular border radius
              border: Border.all(
                color: Colors.white, // Border color
                width: 3.0, // Border width
              ),
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: controller,
                      decoration: InputDecoration(
                        hintText: "Search with ID: qyhZqzVt",
                        hintStyle: TextStyle(
                          fontSize: 15,
                          color: Colors.black.withValues(alpha: 0.4),
                          fontWeight: FontWeight.w500,
                        ),
                        prefixIcon: InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Icon(
                            Icons.arrow_back_ios_new_outlined,
                            color: Colors.black,
                            size: 20,
                            weight: 1,
                          ),
                        ),
                        suffixIcon: InkWell(
                          onTap: () {
                            controller.clear();
                            provider.listApiCall(refresh: true,);
                          },
                          child: Icon(
                            Icons.close_outlined,
                            color: Colors.black,
                            size: 20,
                            weight: 1,
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide(
                            color: Colors.black.withValues(alpha: 0.15),
                            width: 1,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide(
                            color: Colors.black.withValues(alpha: 0.3),
                            width: 1,
                          ),
                        ),
                        filled: true,
                        fillColor: Colors.transparent,
                      ),
                      cursorColor: Colors.red,
                      autofocus: true,
                      onChanged: (text) {
                        provider.listApiCall(refresh: true,text: text);
                      },
                      onFieldSubmitted: (text) {
                        provider.listApiCall(refresh: true,text: text);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Consumer<SearchProvider>(
              builder: (context, provider, _) {
                if (provider.isLoading && provider.hotels.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }

                return RefreshIndicator(
                  onRefresh: () => provider.listApiCall(refresh: true),
                  child: ListView.builder(
                    controller: _scrollController,
                    itemCount:
                        provider.hotels.length + (provider.hasMore ? 1 : 0),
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
                      return HotelSearchCard(hotel: hotel);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
