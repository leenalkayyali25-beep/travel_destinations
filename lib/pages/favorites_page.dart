import 'package:flutter/material.dart';
import 'package:travel_destinations/utils/colors.dart';
import '../models/destination.dart';
import '../widgets/destination_card.dart';
import '../services/favorites_service.dart';
import '../data/destination_data.dart';
import '../widgets/custom_drawer.dart';
import 'package:google_fonts/google_fonts.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  List<String> favoriteNames = [];
  List<Destination> favoriteDestinations = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  void _loadFavorites() async {
    favoriteNames = await FavoritesService.getFavorites();
    setState(() {
      favoriteDestinations = destintions
          .where((dest) => favoriteNames.contains(dest.name))
          .toList();
    });
  }

  bool _canPop(BuildContext context) {
    // يتحقق إذا كانت هناك صفحة للرجوع إليها
    return Navigator.of(context).canPop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CustomDrawer(),
      appBar: AppBar(
        title: Text(
          "Favorites",
          style: GoogleFonts.montserrat(
            color: customColor,
            fontWeight: FontWeight.w700,
            fontSize: 22,
          ),
        ),
        leading: _canPop(context)
            ? IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        )
            : null, // إذا ما في صفحة للرجوع، يظهر زر الهامبورغر تلقائياً
      ),
      body: favoriteDestinations.isEmpty
          ? Center(
        child: Text(
          "No favorites destination yet.",
          style: GoogleFonts.roboto(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: customColor,
          ),
        ),
      )
          : GridView.builder(
        padding: const EdgeInsets.all(10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          childAspectRatio: 0.75,
          mainAxisSpacing: 10,
        ),
        itemCount: favoriteDestinations.length,
        itemBuilder: (context, index) {
          return DestinationCard(destination: favoriteDestinations[index]);
        },
      ),
    );
  }
}
