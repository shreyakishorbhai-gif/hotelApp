import 'package:flutter/material.dart';
import 'package:travelhotelapp/Model/homemodel.dart';
import 'package:travelhotelapp/constant/appbarcustom.dart';
import 'package:travelhotelapp/constant/colors.dart';

class HotelDetailScreen extends StatefulWidget {
  final Data2 hotel;

  const HotelDetailScreen({super.key, required this.hotel});

  @override
  State<HotelDetailScreen> createState() => _HotelDetailScreenState();
}

class _HotelDetailScreenState extends State<HotelDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final address = widget.hotel.propertyAddress;
    final policies = widget.hotel.propertyPoliciesAndAmmenities.data;
    final google = widget.hotel.googleReview.data;
    final marked = widget.hotel.markedPrice;
    final staticPrice = widget.hotel.staticPrice;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(120),
        child: ClipPath(
          clipper: AppBarClipper(),
          child: AppBar(
            title: Text(widget.hotel.propertyName),
            backgroundColor: mainColor,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            widget.hotel.propertyImage.isNotEmpty
                ? Image.network(
                    widget.hotel.propertyImage,
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 180,
                        width: double.infinity,
                        color: Colors.grey[300],
                        child: const Icon(
                          Icons.broken_image,
                          size: 60,
                          color: Colors.grey,
                        ),
                      );
                    },
                  )
                : Container(
                    height: 180,
                    width: double.infinity,
                    color: Colors.grey[300],
                    child: const Icon(
                      Icons.hotel,
                      size: 60,
                      color: Colors.grey,
                    ),
                  ),
            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.hotel.propertyName,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "${widget.hotel.propertyStar} ★ | ${widget.hotel.propertyType.toUpperCase()}",
                    style: const TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Text(
                        marked.displayAmount,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "(${staticPrice.displayAmount} base)",
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  if (widget.hotel.googleReview.reviewPresent)
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.orange, size: 20),
                        Text(
                          "${google.overallRating} (${google.totalUserRating} reviews)",
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  const SizedBox(height: 20),

                  const Text(
                    "Address:",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  Text(
                    "${address.street}, ${address.city}, ${address.state}, ${address.country} - ${address.zipcode}",
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    "Hotel Policies:",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  _buildPolicyItem(
                    "Cancellation Policy",
                    policies.cancelPolicy,
                  ),
                  _buildPolicyItem("Refund Policy", policies.refundPolicy),
                  _buildPolicyItem("Child Policy", policies.childPolicy),
                  _buildPolicyItem("Damage Policy", policies.damagePolicy),
                  _buildPolicyItem(
                    "Property Restriction",
                    policies.propertyRestriction,
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    "Amenities:",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 10,
                    children: [
                      _buildAmenity("Free WiFi", policies.freeWifi),
                      _buildAmenity(
                        "Free Cancellation",
                        policies.freeCancellation,
                      ),
                      _buildAmenity("Pay at Hotel", policies.payAtHotel),
                      _buildAmenity("Pay Now", policies.payNow),
                      _buildAmenity("Couple Friendly", policies.coupleFriendly),
                      _buildAmenity("Pets Allowed", policies.petsAllowed),
                    ],
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPolicyItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("• ", style: TextStyle(fontSize: 18, color: Colors.amber[700])),
          Expanded(
            child: Text("$title: $value", style: const TextStyle(fontSize: 15)),
          ),
        ],
      ),
    );
  }

  Widget _buildAmenity(String name, bool available) {
    return Chip(
      label: Text(name),
      backgroundColor: available ? Colors.green[100] : Colors.grey[300],
      avatar: Icon(

        available ? Icons.check_circle : Icons.cancel,
        color: available ? Colors.green : Colors.red,
        size: 18,
      ),
    );
  }
}
