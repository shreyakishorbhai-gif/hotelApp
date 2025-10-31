import 'package:flutter/material.dart';
import 'package:travelhotelapp/Model/homemodel.dart';
import 'package:travelhotelapp/Screen/homedetailscreen.dart';
import 'package:travelhotelapp/Screen/search_screen.dart';
import 'package:travelhotelapp/constant/appbarcustom.dart';
import '../constant/colors.dart';

class HomeScreen extends StatefulWidget {
  final String visitorToken;
  final List<Data2> properties;

  const HomeScreen({
    super.key,
    required this.visitorToken,
    required this.properties,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(120),
        child: ClipPath(
          clipper: AppBarClipper(),
          child: AppBar(
            title: const Text("Hotels"),
            centerTitle: true,
            backgroundColor: mainColor,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(30), // adjust the radius as needed
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.search),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          SearchScreen(visitorToken: widget.visitorToken),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: widget.properties.length,
        itemBuilder: (context, index) {
          final hotel = widget.properties[index];

          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(8),
              leading: ClipOval(
                child: hotel.propertyImage.isNotEmpty
                    ? Image.network(
                        hotel.propertyImage,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 80,
                            height: 80,
                            color: Colors.grey[300],
                            child: const Icon(
                              Icons.broken_image,
                              color: Colors.grey,
                              size: 40,
                            ),
                          );
                        },
                      )
                    : Container(
                        width: 80,
                        height: 80,
                        color: Colors.grey[300],
                        child: const Icon(
                          Icons.hotel,
                          color: Colors.grey,
                          size: 40,
                        ),
                      ),
              ),
              title: Text(
                hotel.propertyName,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  "${hotel.propertyStar ?? 0} ⭐ | ${hotel.propertyAddress.city ?? 'Unknown'}",
                  style: const TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.grey,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => HotelDetailScreen(hotel: hotel),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
