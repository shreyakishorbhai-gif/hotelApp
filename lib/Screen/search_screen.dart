import 'package:flutter/material.dart';
import '../Api/api_service.dart';
import 'package:travelhotelapp/Model/searchAuto.dart';
import '../Screen/hoteldetail.dart';
import '../constant/appbarcustom.dart';
import '../constant/colors.dart';

class SearchScreen extends StatefulWidget {
  final String visitorToken;
  const SearchScreen({super.key, required this.visitorToken});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _isLoading = false;
  SearchAutoComplete? _searchResult;
  String _errorMessage = "";
  String _latestQuery = "";

  void _onSearchChanged(String value) async {
    final query = value.trim();
    if (query.length < 2) {
      setState(() {
        _searchResult = null;
        _errorMessage = "Start typing to search...";
      });
      return;
    }

    _latestQuery = query;
    setState(() {
      _isLoading = true;
      _errorMessage = "";
    });

    try {
      final result = await ApiService.searchAutoComplete(
        visitorToken: widget.visitorToken,
        inputText: query,
      );


      if (!mounted || _latestQuery != query) return;

      if (result.data == null ||
          result.data?.autoCompleteList == null ||
          _isAllEmpty(result.data!.autoCompleteList!)) {
        setState(() {
          _searchResult = null;
          _errorMessage = "Hotel name, city, state, or country not available.";
        });
      } else {
        setState(() {
          _searchResult = result;
          _errorMessage = "";
        });
      }
    } catch (e) {
      if (!mounted || _latestQuery != query) return;
      setState(() {
        _searchResult = null;
        _errorMessage = "Something went wrong. Please try again.";
      });
    } finally {
      if (mounted && _latestQuery == query) {
        setState(() => _isLoading = false);
      }
    }
  }

  bool _isAllEmpty(AutoCompleteList list) {
    return (list.byPropertyName?.listOfResult?.isEmpty ?? true) &&
        (list.byCity?.listOfResult?.isEmpty ?? true) &&
        (list.byState?.listOfResult?.isEmpty ?? true) &&
        (list.byCountry?.listOfResult?.isEmpty ?? true);
  }

  Widget _buildResultList() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage.isNotEmpty) {
      return Center(
        child: Text(
          _errorMessage,
          style: const TextStyle(fontSize: 16, color: Colors.grey),
          textAlign: TextAlign.center,
        ),
      );
    }

    if (_searchResult == null) {
      return const Center(child: Text("Start typing to search..."));
    }

    final acList = _searchResult!.data?.autoCompleteList;
    if (acList == null) {
      return const Center(child: Text("No data found."));
    }

    final widgets = <Widget>[];

    void addSection(
        String title,
        List listData,
        IconData iconData,
        String Function(dynamic) getTitle, [
          String Function(dynamic)? getSub,
        ]) {
      if (listData.isEmpty) return;

      widgets.add(
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ),
      );

      for (var item in listData) {
        widgets.add(
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 0.5,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: mainColor.withOpacity(0.1),
                child: Icon(iconData, color: mainColor),
              ),
              title: Text(
                getTitle(item),
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              subtitle: getSub != null
                  ? Text(
                getSub(item),
                style: const TextStyle(color: Colors.grey),
              )
                  : null,
              trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
              onTap: () {
                final searchArray = item.searchArray;
                if (searchArray != null &&
                    searchArray.query != null &&
                    searchArray.query.isNotEmpty) {
                  final searchId = searchArray.query[0];
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HotelDetailScreen(
                        visitorToken: widget.visitorToken,
                        searchId: searchId,
                      ),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("No search ID available for this item")),
                  );
                }
              },
            ),
          ),
        );
      }
    }


    addSection(
      "Properties",
      acList.byPropertyName?.listOfResult ?? [],
      Icons.hotel,
          (e) => e.propertyName ?? "",
          (e) => "${e.address?.city ?? ""}, ${e.address?.state ?? ""}",
    );
    addSection(
      "Cities",
      acList.byCity?.listOfResult ?? [],
      Icons.location_city,
          (e) => e.valueToDisplay,
          (e) => "${e.address?.state ?? ""}, ${e.address?.country ?? ""}",
    );
    addSection(
      "States",
      acList.byState?.listOfResult ?? [],
      Icons.map,
          (e) => e.valueToDisplay,
    );
    addSection(
      "Countries",
      acList.byCountry?.listOfResult ?? [],
      Icons.flag,
          (e) => e.valueToDisplay,
    );


    if (widgets.isEmpty) {
      return const Center(
        child: Text(
          "Hotel name, city, state, or country not available.",
          style: TextStyle(fontSize: 16, color: Colors.grey),
          textAlign: TextAlign.center,
        ),
      );
    }

    return ListView(children: widgets);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
      preferredSize: const Size.fromHeight(120),
        child: ClipPath(
          clipper: AppBarClipper(),
          child: AppBar(
            backgroundColor: mainColor,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(30),
              ),
            ),
            title: TextField(
              controller: _controller,
              onChanged: _onSearchChanged,
              decoration: const InputDecoration(
                hintText: "Search hotels, city, state, or country...",
                border: InputBorder.none,
              ),
            ),
          ),
        ),
      ),
      body: _buildResultList(),
    );
  }
}
