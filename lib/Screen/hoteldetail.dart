import 'package:flutter/material.dart';
import '../constant/appbarcustom.dart';
import '../constant/colors.dart';
import '../Api/api_service.dart';
import '../Model/getPropertyModel.dart';

class HotelDetailScreen extends StatefulWidget {
  final String visitorToken;
  final String searchId;

  const HotelDetailScreen({
    super.key,
    required this.visitorToken,
    required this.searchId,
  });

  @override
  State<HotelDetailScreen> createState() => _HotelDetailScreenState();
}

class _HotelDetailScreenState extends State<HotelDetailScreen> {
  bool _isLoading = true;
  bool _isLoadingMore = false;
  bool _hasMoreData = true;

  final int _limit = 5;

  List<Data1> _hotels = [];
  List<String> _excludedHotels = [];
  String _errorMessage = "";

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _fetchHotels();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200 &&
        !_isLoadingMore &&
        _hasMoreData) {
      _loadMoreHotels();
    }
  }

  Future<void> _fetchHotels({bool isRefresh = false}) async {
    if (isRefresh) {
      setState(() {
        _hotels.clear();
        _excludedHotels.clear();
        _hasMoreData = true;
      });
    }

    setState(() {
      _isLoading = true;
      _errorMessage = "";
    });

    try {
      final result = await ApiService.fetchSearchResultHotels(
        visitorToken: widget.visitorToken,
        searchId: widget.searchId,
        limit: _limit,
        preloaderList: _excludedHotels,
      );

      final hotels = result["hotels"] as List<Data1>;
      final excluded = result["excluded"] as List<String>;

      if (!mounted) return;

      setState(() {
        _hotels = hotels;
        _excludedHotels = excluded;
        _hasMoreData = hotels.length == _limit;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = "Failed to load hotel details: $e");
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _loadMoreHotels() async {
    if (_isLoadingMore || !_hasMoreData) return;

    setState(() => _isLoadingMore = true);

    try {
      final result = await ApiService.fetchSearchResultHotels(
        visitorToken: widget.visitorToken,
        searchId: widget.searchId,
        limit: _limit,
        preloaderList: _excludedHotels,
      );

      final newHotels = result["hotels"] as List<Data1>;
      final excluded = result["excluded"] as List<String>;

      if (!mounted) return;

      if (newHotels.isNotEmpty) {
        setState(() {
          _hotels.addAll(newHotels);
          _excludedHotels = excluded;
          _hasMoreData = newHotels.length == _limit;
        });
      } else {
        setState(() => _hasMoreData = false);
      }
    } catch (e) {
      debugPrint("Pagination error: $e");
    } finally {
      if (mounted) setState(() => _isLoadingMore = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(120),
        child: ClipPath(
          clipper: AppBarClipper(),
          child: AppBar(
            title: const Text("Hotel Details"),
            backgroundColor: mainColor,
            centerTitle: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
          ),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _errorMessage.isNotEmpty
          ? Center(child: Text(_errorMessage))
          : RefreshIndicator(
              onRefresh: () => _fetchHotels(isRefresh: true),
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(8),
                itemCount: _hotels.length + (_isLoadingMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == _hotels.length) {
                    return const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                  final hotel = _hotels[index];
                  return _buildHotelCard(hotel);
                },
              ),
            ),
    );
  }

  Widget _buildHotelCard(Data1 hotel) {
    final review = hotel.googleReview?.data;
    final deals = hotel.availableDeals;

    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          hotel.images.isNotEmpty
              ? Image.network(
                  hotel.images.first,
                  height: 180,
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
                  child: const Icon(Icons.hotel, size: 60, color: Colors.grey),
                ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(hotel.propertyName),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        "${hotel.address?.city ?? ''}, ${hotel.address?.country ?? ''}",
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: List.generate(
                    hotel.propertyStar ?? 0,
                    (index) =>
                        const Icon(Icons.star, color: Colors.amber, size: 18),
                  ),
                ),
                const SizedBox(height: 6),
                if (hotel.roomName != null) Text("Room: ${hotel.roomName}"),
                const SizedBox(height: 8),
                Row(
                  children: [
                    if (hotel.markedPrice != null)
                      Text(
                        hotel.markedPrice!.displayAmount,
                        style: const TextStyle(
                          color: Colors.redAccent,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    const SizedBox(width: 6),
                    if (hotel.propertyMinPrice != null)
                      Text(
                        hotel.propertyMinPrice!.displayAmount,
                        style: const TextStyle(
                          color: Colors.green,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    if (hotel.propertyMaxPrice != null)
                      Text(
                        " - ${hotel.propertyMaxPrice!.displayAmount}",
                        style: const TextStyle(color: Colors.green),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                if (review != null)
                  Row(
                    children: [
                      const Icon(Icons.reviews, color: Colors.blue, size: 18),
                      const SizedBox(width: 4),
                      Text(
                        "${review.overallRating.toStringAsFixed(1)} ★ (${review.totalUserRating} reviews)",
                        style: const TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                const SizedBox(height: 8),
                if (deals.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Available Deals:",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      ...deals.map(
                        (deal) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.local_offer_outlined,
                                size: 16,
                                color: Colors.orange,
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  "${deal.headerName} — ${deal.price.displayAmount}",
                                  style: const TextStyle(fontSize: 13),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
