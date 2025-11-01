import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String name;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.name,
    required this.onTap,
  });

  String get imageUrl {
    // Convert category name to lowercase for case-insensitive matching
    final category = name.toLowerCase();

    // Map category names to appropriate image URLs
   return switch (category.toLowerCase()) {
  'general knowledge' =>
    'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?auto=format&fit=crop&w=800&q=80',
  'entertainment: books' =>
    'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?auto=format&fit=crop&w=800&q=80',
  'entertainment: film' =>
    'https://images.unsplash.com/photo-1505685296765-3a2736de412f?auto=format&fit=crop&w=800&q=80',
  'entertainment: music' =>
    'https://images.unsplash.com/photo-1511379938547-c1f69419868d?auto=format&fit=crop&w=800&q=80',
  'entertainment: musicals & theatres' =>
    'https://images.unsplash.com/photo-1525186402429-b4ff38bedbec?auto=format&fit=crop&w=800&q=80',
  'entertainment: television' =>
    'https://images.unsplash.com/photo-1588702547923-7093a6c3ba33?auto=format&fit=crop&w=800&q=80',
  'entertainment: video games' =>
    'https://images.unsplash.com/photo-1616469829581-73993eb86b02?auto=format&fit=crop&w=800&q=80',
  'entertainment: board games' =>
    'https://images.unsplash.com/photo-1600431521340-491eca880813?auto=format&fit=crop&w=800&q=80',
  'science & nature' =>
    'https://images.unsplash.com/photo-1507413245164-6160d8298b31?auto=format&fit=crop&w=800&q=80',
  'science: computers' =>
    'https://images.unsplash.com/photo-1518770660439-4636190af475?auto=format&fit=crop&w=800&q=80',
  'science: mathematics' =>
    'https://images.unsplash.com/photo-1535909339361-9b4b84bdfaa9?auto=format&fit=crop&w=800&q=80',
  'mythology' =>
    'https://images.unsplash.com/photo-1532354058429-44894f9ccf82?auto=format&fit=crop&w=800&q=80',
  'sports' =>
    'https://images.unsplash.com/photo-1461896836934-ffe607ba8211?auto=format&fit=crop&w=800&q=80',
  'geography' =>
    'https://images.unsplash.com/photo-1526778548025-fa2f459cd5c1?auto=format&fit=crop&w=800&q=80',
  'history' =>
    'https://images.unsplash.com/photo-1461360370896-922624d12aa1?auto=format&fit=crop&w=800&q=80',
  'politics' =>
    'https://images.unsplash.com/photo-1528747045269-390fe33c19d3?auto=format&fit=crop&w=800&q=80',
  'art' =>
    'https://images.unsplash.com/photo-1460661419201-fd4cecdf8a8b?auto=format&fit=crop&w=800&q=80',
  'celebrities' =>
    'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=800&q=80',
  'animals' =>
    'https://images.unsplash.com/photo-1501706362039-c6e80948bb32?auto=format&fit=crop&w=800&q=80',
  'vehicles' =>
    'https://images.unsplash.com/photo-1517948430535-1e2469a1b0b1?auto=format&fit=crop&w=800&q=80',
  'entertainment: comics' =>
    'https://images.unsplash.com/photo-1600508773930-3d3b2b20a2c1?auto=format&fit=crop&w=800&q=80',
  'science: gadgets' =>
    'https://images.unsplash.com/photo-1542751110-97427bbecf20?auto=format&fit=crop&w=800&q=80',
  'entertainment: japanese anime & manga' =>
    'https://images.unsplash.com/photo-1621451537084-482c7303f9f3?auto=format&fit=crop&w=800&q=80',
  'entertainment: cartoon & animations' =>
    'https://images.unsplash.com/photo-1586953208448-063e6e1a2d52?auto=format&fit=crop&w=800&q=80',
  _ =>
    'https://images.unsplash.com/photo-1457369804613-52c61a468e7d?auto=format&fit=crop&w=800&q=80',
};

  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Stack(
          children: [
            // Background Image
            Positioned.fill(
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
              ),
            ),
            // Gradient overlay to ensure text visibility
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.3),
                      Colors.black.withOpacity(0.6),
                    ],
                  ),
                ),
              ),
            ),
            // Text
            Center(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
