import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/favorites_service.dart';

class MealCard extends StatefulWidget {
  final MealSummary meal;
  final VoidCallback onTap;

  const MealCard({
    super.key,
    required this.meal,
    required this.onTap,
  });

  @override
  State<MealCard> createState() => _MealCardState();
}

class _MealCardState extends State<MealCard> {
  @override
  Widget build(BuildContext context) {
    final isFav = FavoritesService.isFavorite(widget.meal.id);

    return InkWell(
      onTap: widget.onTap,
      child: Card(
        child: Stack(
          children: [
            Column(
              children: [
                Image.network(
                  widget.meal.thumb,
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    widget.meal.name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),

            // ❤️ FAVORITE BUTTON
            Positioned(
              top: 6,
              right: 6,
              child: IconButton(
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: Colors.red,
                ),
                onPressed: () {
                  setState(() {
                    FavoritesService.toggleFavorite(widget.meal);
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
