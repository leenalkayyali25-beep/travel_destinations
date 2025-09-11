import 'package:flutter/material.dart';
import '../models/destination.dart';
import '../main.dart';
import '../utils/colors.dart';
import '../services/shared_preferences_service.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailsPage extends StatefulWidget {
  final Destination destination;

  const DetailsPage({super.key, required this.destination});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkFavorite();
  }

  void _checkFavorite() async {
    bool fav = await FavoritesService.isFavorite(widget.destination.name);
    setState(() {
      isFavorite = fav;
    });
  }

  void _toggleFavorite() async {
    if (isFavorite) {
      bool confirm = await showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Remove Favorite', style: GoogleFonts.roboto(fontWeight: FontWeight.bold)),
          content: Text('Are you sure you want to remove this destination from favorites?', style: GoogleFonts.roboto()),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: Text('Cancel', style: GoogleFonts.roboto())),
            TextButton(onPressed: () => Navigator.pop(context, true), child: Text('Remove', style: GoogleFonts.roboto(color: Colors.red))),
          ],
        ),
      );
      if (confirm) {
        await FavoritesService.removeFavorite(widget.destination.name);
        setState(() => isFavorite = false);
      }
    } else {
      await FavoritesService.addFavorite(widget.destination.name);
      setState(() => isFavorite = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.destination.name,
          style: GoogleFonts.montserrat(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: customColor,
        iconTheme: const IconThemeData(
          color: Colors.white, // زر Back أبيض
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(25),
                    bottomRight: Radius.circular(25),
                  ),
                  child: Image.asset(
                    widget.destination.image,
                    width: double.infinity,
                    height: 250,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  bottom: 20,
                  left: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.destination.name,
                        style: GoogleFonts.openSans(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          shadows: const [
                            Shadow(
                              color: Colors.black54,
                              offset: Offset(1, 1),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                      ),
                      Text(
                        widget.destination.country,
                        style: GoogleFonts.roboto(
                          color: Colors.white70,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                widget.destination.description,
                style: GoogleFonts.roboto(
                  fontSize: 16,
                  height: 1.5,
                  fontStyle: FontStyle.normal,
                ),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: customColor,
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, color: Colors.white),
              label: Text(
                isFavorite ? 'Remove from Favorites' : 'Add to Favorites',
                style: GoogleFonts.roboto(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              onPressed: _toggleFavorite,
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
