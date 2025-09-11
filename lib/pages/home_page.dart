import 'package:flutter/material.dart';
import 'package:travel_destinations/data/destination_data.dart';
import 'package:travel_destinations/pages/profile_page.dart';
import 'package:travel_destinations/widgets/destination_card.dart';
import '../models/destination.dart';
import '../utils/colors.dart';
import '../widgets/custom_drawer.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Destination> destinationsList = List.from(destintions);
  List<Destination> filteredList = List.from(destintions); // قائمة البحث

  // فلترة الوجهات حسب الاسم فقط
  void _filterSearch(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredList = List.from(destinationsList);
      } else {
        filteredList = destinationsList
            .where((dest) => dest.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  void sortDestinations(String value) {
    setState(() {
      if (value == 'sort_name') {
        destinationsList.sort((a, b) => a.name.compareTo(b.name));
      } else if (value == 'sort_country') {
        destinationsList.sort((a, b) => a.country.compareTo(b.country));
      }
      // بعد الفرز، نطبق البحث لتحديث القائمة
      _filterSearch('');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Travel Explorer",
          style: GoogleFonts.montserrat(
            color: customColor,
            fontWeight: FontWeight.w800,
            fontSize: 22,
          ),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort),
            onSelected: sortDestinations,
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'sort_name', child: Text('Sort by Name')),
              PopupMenuItem(value: 'sort_country', child: Text('Sort by Country')),
            ],
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              decoration: InputDecoration(
                hintText: "Search by Name...",
                hintStyle: GoogleFonts.roboto(
                  color: Colors.grey,
                  fontSize: 14,
                ),
                labelStyle: GoogleFonts.roboto(
                  color: Colors.black45,
                  fontSize: 14,
                ),
                prefixIcon: const Icon(Icons.search),
                border: UnderlineInputBorder(
                  borderSide: const BorderSide(width: 2),
                  borderRadius: BorderRadius.circular(20),
                ),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: customColor, width: 1),
                  borderRadius: BorderRadius.circular(20),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: customColor, width: 1),
                  borderRadius: BorderRadius.circular(20),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              onChanged: _filterSearch,
            ),
          ),
        ),
      ),
      drawer: const CustomDrawer(),
      body: filteredList.isEmpty
          ? Center(
        child: Text(
          "No destinations found.",
          style: GoogleFonts.roboto(fontSize: 16, color: Colors.black54),
        ),
      )
          : GridView.builder(
        padding: const EdgeInsets.all(10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.75,
        ),
        itemCount: filteredList.length,
        itemBuilder: (context, index) {
          return DestinationCard(destination: filteredList[index]);
        },
      ),
    );
  }
}
