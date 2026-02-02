import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'info.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final bgColor = Colors.grey[200];
    final promoColor = Color(0xffB1464A);
    final bottomNavColor = Color(0xFF9B5653);

    return Scaffold(
      backgroundColor: bgColor,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(Icons.menu, size: 28),
                    Row(
                      children: const [
                        Icon(Icons.location_on_outlined, size: 20),
                        SizedBox(width: 4),
                        Text("Angren", style: TextStyle(fontSize: 16)),
                      ],
                    ),
                    CircleAvatar(
                      backgroundColor: Colors.brown,
                      child: const Icon(
                        Icons.person_outline,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Container(
                height: 115,
                width: 366,
                decoration: BoxDecoration(
                  color: promoColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 10,
                      ),
                      child: Text(
                        'Get 32% Promo',
                        style: GoogleFonts.nunito(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 28),
                      child: Container(
                        height: 35,
                        width: 118,
                        decoration: BoxDecoration(
                          color: Color.fromRGBO(217, 217, 217, 30),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Center(
                          child: Text(
                            "Buy Food",
                            style: GoogleFonts.kaiseiOpti(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                height: 57,
                width: 366,
                decoration: BoxDecoration(
                  color: Color(0xffFFFFFF),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Text(
                    "Search Here",
                    style: GoogleFonts.kaiseiOpti(color: Color(0xffB6B2B2)),
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: SizedBox(
              height: 60,
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                scrollDirection: Axis.horizontal,
                children: [
                  _CategoryChip(iconPath: 'assets/sushi.png', label: 'Sushi'),
                  _CategoryChip(iconPath: 'assets/ramen.png', label: 'Ramen'),
                  _CategoryChip(iconPath: 'assets/combo.png', label: 'Combo'),
                  _CategoryChip(iconPath: 'assets/ramen.png', label: 'Temaki'),
                  _CategoryChip(iconPath: 'assets/combo.png', label: 'Drinks'),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: SizedBox(
              height: 170,
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                children: [
                  _FoodCard(
                    imagePath: "assets/sushi.png",
                    title: 'Original Sushi',
                    price: 21.00,
                    rating: 4.8,
                  ),
                  const SizedBox(width: 12),
                  _FoodCard(
                    imagePath: "assets/dango.png",
                    title: 'Dango',
                    price: 22.00,
                    rating: 5.0,
                  ),
                  const SizedBox(width: 12),
                  _FoodCard(
                    imagePath: "assets/salmon.png",
                    title: 'Shrimp sushi',
                    price: 20.00,
                    rating: 4.2,
                  ),
                  const SizedBox(width: 12),
                  _FoodCard(
                    imagePath: "assets/shrimp1.jpeg",
                    title: 'Salmon Eggs',
                    price: 20.00,
                    rating: 4.2,
                  ),
                  const SizedBox(width: 12),
                  _FoodCard(
                    imagePath: "assets/temaki1.jpeg",
                    title: 'Temaki',
                    price: 20.00,
                    rating: 4.2,
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 0, 8),
              child: Text(
                'Popular Food',
                style: GoogleFonts.kaiseiOpti(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) => InfoPage(
                          imagePath: 'assets/salmon.png',
                          title: 'Salmon Eggs',
                          price: 25.00,
                          rating: 4.8,
                        ),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        "assets/salmon.png",
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Salmon Eggs',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Text(
                                  '\$ 25.00',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 12),
                                Icon(Icons.star, color: Colors.amber, size: 20),
                                SizedBox(width: 4),
                                Text('4.8'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 15)),

          SliverToBoxAdapter(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) => InfoPage(
                          imagePath: 'assets/sushi.png',
                          title: 'Sushi',
                          price: 25.00,
                          rating: 5.0,
                        ),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        "assets/sushi.png",
                        width: 70,
                        height: 70,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Sushi',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Text(
                                  '\$ 25.00',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 12),
                                Icon(Icons.star, color: Colors.amber, size: 20),
                                SizedBox(width: 4),
                                Text('5.0'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SliverPadding(padding: EdgeInsets.only(bottom: 80)),
        ],
      ),
      bottomNavigationBar: Container(
        height: 80,
        decoration: BoxDecoration(
          color: bottomNavColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            const _BottomNavButton(
              icon: "assets/kometsu_logo2.png",
              label: "Home",
              isActive: true,
            ),
            const _BottomNavButton(
              icon: Icons.shopping_basket_outlined,
              label: "Basket",
              isActive: true,
            ),
            const _BottomNavButton(
              icon: Icons.person,
              label: "Profile",
              isActive: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String iconPath;
  final String label;

  const _CategoryChip({required this.iconPath, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Image.asset(iconPath, width: 35, height: 35),
          const SizedBox(width: 6),
          Text(label, style: GoogleFonts.kaiseiOpti()),
        ],
      ),
    );
  }
}

class _FoodCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final double price;
  final double rating;

  const _FoodCard({
    required this.imagePath,
    required this.title,
    required this.price,
    required this.rating,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (context) => InfoPage(
                  imagePath: this.imagePath,
                  title: this.title,
                  price: this.price,
                  rating: this.rating,
                ),
          ),
        );
      },
      child: Container(
        width: 140,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    height: 90,
                    width: 140,
                    color: Colors.grey[200],
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Image.asset(imagePath),
                      ),
                    ),
                  ),
                ),

                Positioned(
                  top: 6,
                  right: 6,
                  child: Icon(
                    Icons.favorite_border,
                    color: Colors.grey[300],
                    size: 20,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Text(
              title,
              style: GoogleFonts.kaiseiOpti(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 4),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '\$ ${price.toStringAsFixed(2)}',
                  style: GoogleFonts.kaiseiOpti(fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      rating.toString(),
                      style: GoogleFonts.kaiseiOpti(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomNavButton extends StatelessWidget {
  final dynamic icon;
  final String label;
  final bool isActive;

  const _BottomNavButton({
    required this.icon,
    required this.label,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color color = isActive ? Colors.white : Colors.white70;

    Widget buildIcon() {
      if (icon is IconData) {
        return Icon(icon as IconData, color: color, size: 24);
      } else if (icon is String) {
        return Image.asset(icon as String, width: 40, height: 40, color: color);
      } else {
        return const SizedBox();
      }
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        buildIcon(),
        const SizedBox(height: 4),
        Text(label, style: GoogleFonts.kaiseiOpti(color: color, fontSize: 12)),
      ],
    );
  }
}
