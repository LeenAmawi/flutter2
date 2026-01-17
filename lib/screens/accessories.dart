import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home.dart';

import 'package:untitled3/app_state.dart';

class accessories extends StatelessWidget {
  accessories({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(context),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              //////////////////1..........................
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  SaleCard(
                    title: 'Eco Glass Sip',
                    price: 1.99,
                    imagePath: 'assets/accessories1.jpeg',
                  ),
                  SaleCard(
                    title: 'Sip Charm',
                    price: 3.50,
                    imagePath: 'assets/accessories2.jpeg',
                  ),
                ],
              ),
              const SizedBox(height: 20),

              ////////////////////2........................
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  SaleCard(
                    title: 'GlassMix Spoon',
                    price: 2.00,
                    imagePath: 'assets/accessories3.jpeg',
                  ),
                  SaleCard(
                    title: 'Crystal Sip Coaster',
                    price: 3.75,
                    imagePath: 'assets/accessories4.jpeg',
                  ),
                ],
              ),
              const SizedBox(height: 20),

              ////////////////////3........................
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  SaleCard(
                    title: 'Pure Glass Base',
                    price: 4.00,
                    imagePath: 'assets/accessories5.jpeg',
                  ),
                  SaleCard(
                    title: 'Elegant Sip Plate',
                    price: 3.75,
                    imagePath: 'assets/accessories6.jpeg',
                  ),
                ],
              ),
              const SizedBox(height: 20),

              ////////////////////4........................
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  SaleCard(
                    title: 'Calm Brew Cloth',
                    price: 2.00,
                    imagePath: 'assets/accessories7.jpeg',
                  ),
                  SaleCard(
                    title: 'BrewWood Base',
                    price: 7.75,
                    imagePath: 'assets/accessories8.jpeg',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SaleCard extends StatefulWidget {
  final String title;
  final double price;
  final String imagePath;

  const SaleCard({
    super.key,
    required this.title,
    required this.price,
    required this.imagePath,
  });

  @override
  State<SaleCard> createState() => _SaleCardState();
}

class _SaleCardState extends State<SaleCard> {
  int quantity = 1;

  String get _id => '${widget.title}__${widget.imagePath}';

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.lime[900]!, width: 1.2),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          /////// favourites (REAL + auto update) ///////////////////////////
          Align(
            alignment: Alignment.topRight,
            child: ValueListenableBuilder<List<Map<String, dynamic>>>(
              valueListenable: AppState.favorites,
              builder: (context, favorites, _) {
                final fav = favorites.any((p) => (p['id'] ?? '') == _id);

                return IconButton(
                  icon: Icon(
                    fav ? Icons.favorite : Icons.favorite_border,
                    color: Colors.red,
                  ),
                  onPressed: () {
                    AppState.toggleFavorite({
                      'id': _id,
                      'name': widget.title,
                      'price': 'Price: ${widget.price}\$',
                      'imageUrl': widget.imagePath,
                    });
                  },
                );
              },
            ),
          ),

          ////////////////////// title
          Text(
            widget.title,
            style: GoogleFonts.eduSaBeginner(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.lime[900],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),

          ////////image
          Image.asset(
            widget.imagePath,
            height: 120,
            fit: BoxFit.cover,
            width: 120,
          ),
          const SizedBox(height: 6),

          /////////////////////////////////price
          Text(
            'Price: ${widget.price}\$',
            style: const TextStyle(fontSize: 14),
          ),
          const SizedBox(height: 4),

          // quantity
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.remove, size: 18),
                onPressed: () {
                  if (quantity > 1) {
                    setState(() => quantity--);
                  }
                },
              ),
              Text(quantity.toString()),
              IconButton(
                icon: const Icon(Icons.add, size: 18),
                onPressed: () {
                  setState(() => quantity++);
                },
              ),
            ],
          ),

          //////////////////// cart (REAL) ///////////////////////
          ElevatedButton(
            onPressed: () {
              AppState.addToCart(context, {
                'id': _id,
                'name': widget.title,
                'price': 'Price: ${widget.price}\$',
                'imageUrl': widget.imagePath,
                'quantity': quantity,
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.lime[900],
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.shopping_cart, size: 18),
                SizedBox(width: 6),
                Text('Add to cart'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
