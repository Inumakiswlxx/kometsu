import 'package:flutter/material.dart';
import 'package:kometsu/pages/home.dart';

class InfoPage extends StatelessWidget {
  final String imagePath;
  final String title;
  final double price;
  final double rating;

  const InfoPage({
    super.key,
    required this.imagePath,
    required this.title,
    required this.price,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sushi Info',
      theme: ThemeData(
        fontFamily: 'Georgia',
        scaffoldBackgroundColor: Colors.black87,
      ),
      home: SushiInfoPage(
        imageAsset: imagePath,
        title: title,
        price: price,
        rating: rating,
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SushiInfoPage extends StatefulWidget {
  final String imageAsset;
  final String title;
  final double price;
  final double rating;

  const SushiInfoPage({
    super.key,
    required this.imageAsset,
    required this.title,
    required this.price,
    required this.rating,
  });

  @override
  State<SushiInfoPage> createState() => _SushiInfoPageState();
}

class _SushiInfoPageState extends State<SushiInfoPage> {
  int quantity = 1;
  bool _isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomSheet: _buildBottomSheet(),
      body: SafeArea(
        child: ScrollConfiguration(
          behavior: _NoScrollbarBehavior(),
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 300,
                pinned: false,
                floating: false,
                backgroundColor: Colors.white,
                elevation: 0,
                toolbarHeight: 80,
                leadingWidth: 60,
                leading: Padding(
                  padding: const EdgeInsets.only(left: 16, top: 12),
                  child: IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios,
                      color: Colors.black87,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomePage(),
                        ),
                      );
                    },
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 16, top: 12),
                    child: IconButton(
                      icon: Icon(
                        _isLiked ? Icons.favorite : Icons.favorite_border,
                        color: _isLiked ? Colors.red : Colors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          _isLiked = !_isLiked;
                        });
                      },
                    ),
                  ),
                ],
                flexibleSpace: LayoutBuilder(
                  builder: (context, constraints) {
                    bool isVisible =
                        constraints.maxHeight >
                        kToolbarHeight + MediaQuery.of(context).padding.top;
                    return isVisible
                        ? Stack(
                          children: [
                            Positioned.fill(
                              child: Image.asset(
                                'assets/gray_kanji.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 16),
                                child: Image.asset(
                                  'assets/black_kanji.png',
                                  width: 140,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Image.asset(
                                widget.imageAsset,
                                width: 260,
                                height: 140,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ],
                        )
                        : Container();
                  },
                ),
              ),

              SliverPadding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber.shade700),
                        const SizedBox(width: 4),
                        Text(
                          widget.rating.toStringAsFixed(1),
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Ingredients',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _ingredientChip(
                          iconAsset: 'assets/rice.png',
                          label: 'Rice',
                          textColor: Colors.black87,
                        ),
                        const SizedBox(width: 8),
                        _ingredientChip(
                          iconAsset: 'assets/salmon.png',
                          label: 'Salmon',
                          textColor: Colors.black87,
                        ),
                        const SizedBox(width: 8),
                        _ingredientChip(
                          iconAsset: 'assets/shoyu.png',
                          label: 'Shoyu',
                          textColor: Colors.black87,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Description',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'The nigiri consists of a small portion of rice and pieces of fish and other seafood on top. With an oval shape and a deep and striking flavor, precisely because the fish is the star of the dish, nigiri is usually eaten with the hands. But don\'t worry: although this is an ancient tradition, the use of chopsticks is also correct.',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.4,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 140),
                    const Text(
                      'The nigiri consists of a small portion of rice and pieces of fish and other seafood on top. With an oval shape and a deep and striking flavor, precisely because the fish is the star of the dish, nigiri is usually eaten with the hands. But don\'t worry: although this is an ancient tradition, the use of chopsticks is also correct.',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.4,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 140),
                    const Text(
                      'The nigiri consists of a small portion of rice and pieces of fish and other seafood on top. With an oval shape and a deep and striking flavor, precisely because the fish is the star of the dish, nigiri is usually eaten with the hands. But don\'t worry: although this is an ancient tradition, the use of chopsticks is also correct.',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.4,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 140),
                    const Text(
                      'The nigiri consists of a small portion of rice and pieces of fish and other seafood on top. With an oval shape and a deep and striking flavor, precisely because the fish is the star of the dish, nigiri is usually eaten with the hands. But don\'t worry: although this is an ancient tradition, the use of chopsticks is also correct.',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.4,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 140),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _ingredientChip({
    required String iconAsset,
    required String label,
    Color textColor = Colors.black87,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Image.asset(iconAsset, width: 24, height: 24, fit: BoxFit.cover),
          const SizedBox(width: 6),
          Text(label, style: TextStyle(color: textColor)),
        ],
      ),
    );
  }

  Widget _buildBottomSheet() {
    final double totalPrice = widget.price * quantity;

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFA45A5A),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      height: 90,
      child: Row(
        children: [
          Text(
            '\$ ${totalPrice.toStringAsFixed(2)}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
          const Spacer(),
          InkWell(
            onTap: () {
              setState(() {
                if (quantity > 1) quantity--;
              });
            },
            child: CircleAvatar(
              radius: 16,
              backgroundColor: Colors.brown.shade700,
              child: const Icon(Icons.remove, color: Colors.white, size: 18),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            '$quantity',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 10),
          InkWell(
            onTap: () {
              setState(() {
                quantity++;
              });
            },
            child: CircleAvatar(
              radius: 16,
              backgroundColor: Colors.brown.shade700,
              child: const Icon(Icons.add, color: Colors.white, size: 18),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.arrow_forward_ios, size: 18),
              label: const Text('Buy Now', style: TextStyle(fontSize: 16)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.brown.shade300,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NoScrollbarBehavior extends ScrollBehavior {
  @override
  Widget buildScrollbar(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }
}
