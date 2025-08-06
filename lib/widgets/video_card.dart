import 'package:flutter/material.dart';

class VideoCard extends StatelessWidget {
  final String title;
  final String tutor;
  final double rating;
  final Color color;
  final String thumbnailUrl;
  final bool isPaid; // NEW

  const VideoCard({
    super.key,
    required this.title,
    required this.tutor,
    required this.rating,
    required this.color,
    required this.thumbnailUrl,
    required this.isPaid, // NEW
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      height: 230,
      child: Card(
        elevation: 0,
        color: color.withOpacity(0.2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Thumbnail with lock overlay
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                  child: Image.network(
                    thumbnailUrl,
                    height: 90,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: double.infinity,
                      height: 90,
                      color: Colors.grey[300],
                      child: const Icon(Icons.broken_image),
                    ),
                  ),
                ),
                if (isPaid)
                  const Positioned(
                    top: 8,
                    right: 8,
                    child: Icon(Icons.lock, color: Colors.white, size: 30),
                  ),
              ],
            ),

            // Info
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text("by $tutor", style: const TextStyle(fontSize: 12, color: Colors.black54)),
                    const Spacer(),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.orange, size: 16),
                        Text(rating.toString()),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.amber,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            isPaid ? "Buy now" : "Watch now",
                            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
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
