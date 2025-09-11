import 'package:flutter/material.dart';
import '../models/destination.dart';
import '../pages/details_page.dart';
import '../services/favorites_service.dart';
import '../utils/colors.dart';

class DestinationCard extends StatefulWidget {
  final Destination destination;
  final VoidCallback? onFavoriteChanged;

  const DestinationCard({
    super.key,
    required this.destination,
    this.onFavoriteChanged,
  });

  @override
  State<DestinationCard> createState() => _DestinationCardState();
}

class _DestinationCardState extends State<DestinationCard> {
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkFavorite();
  }

  void _checkFavorite() async {
    bool favorite = await FavoritesService.isFavorites(widget.destination.name);
    setState(() {
      isFavorite = favorite;
    });
  }

  void _toggleFavorite() async {
    if (isFavorite) {
      await FavoritesService.removeFavorites(widget.destination.name);
    } else {
      await FavoritesService.addFavorites(widget.destination.name);
    }
    _checkFavorite();
    if (widget.onFavoriteChanged != null) widget.onFavoriteChanged!();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) =>
                  DetailsPage(destination: widget.destination)),
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 5,
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            // الصورة
            Image.asset(
              widget.destination.image,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),

            // Overlay للنصوص + زر Favorite
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.5)
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // اسم الوجهة والدولة
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          widget.destination.name,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16),
                        ),
                        Text(
                          widget.destination.country,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),

                    // زر Favorite على شكل لوز
                    InkWell(
                      onTap: _toggleFavorite,
                      borderRadius: BorderRadius.circular(30),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: customColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
