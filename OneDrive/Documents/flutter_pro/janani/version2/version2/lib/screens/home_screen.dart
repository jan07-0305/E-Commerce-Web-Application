import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  void _onItemTapped(int index) {
    if (_currentIndex == index) return;

    setState(() {
      _currentIndex = index;
    });

    switch (index) {
      case 1:
        Navigator.pushNamed(context, '/wishlist').then((_) {
          setState(() {
            _currentIndex = 0;
          });
        });
        break;
      case 2:
        Navigator.pushNamed(context, '/checkout').then((_) {
          setState(() {
            _currentIndex = 0;
          });
        });
        break;
      case 3:
        Navigator.pushNamed(context, '/search').then((_) {
          setState(() {
            _currentIndex = 0;
          });
        });
        break;
      case 4:
        Navigator.pushNamed(context, '/settings').then((_) {
          setState(() {
            _currentIndex = 0;
          });
        });
        break;
    }
  }

  final List<String> featuredImages = [
    'assests/ellipse_4.png',
    'assests/unsplash__3Q3tsJ01nc.png',
    'assests/unsplash_GCDjllzoKLo.png',
    'assests/unsplash_xPJYL0l5Ii8.png',
    'assests/unsplash_OYYE4g-I5ZQ.png',
    'assests/image_15.jpg',
    'assests/offer.png'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assests/logo.png',
              height: 30,
              width: 30,
            ),
            SizedBox(width: 8),
            Text('Stylish'),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_bag),
            onPressed: () => Navigator.pushNamed(context, '/shoppingBag'),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // Search Bar
          TextField(
            decoration: InputDecoration(
              hintText: 'Search any Product...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          SizedBox(height: 20),

          // Featured Section
          Text('All Featured', style: Theme.of(context).textTheme.titleLarge),
          SizedBox(height: 10),
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: featuredImages.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage(featuredImages[index]),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 20),

          // Promotion Banner
          Container(
            height: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.pinkAccent[100],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                'assests/group_33726.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(height: 20),

          // Deal of the Day Section
          Text("Deal of the Day", style: Theme.of(context).textTheme.titleLarge),
          SizedBox(height: 10),
          SizedBox(
            height: 270,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildHorizontalProductCard(
                  image: 'assests/image_15.jpg',
                  title: "Women's Printed Kurta",
                  description: "Neque porro quisquam est qui dolorem ipsum quia",
                  price: '₹190',
                  oldPrice: '₹380',
                  discount: "50% OFF",
                ),
                SizedBox(width: 10),
                _buildHorizontalProductCard(
                  image: 'assests/image_1.png',
                  title: "HRX by Hrithik Roshan",
                  description: "Neque porro quisquam est qui dolorem ipsum quia",
                  price: '₹2499',
                  oldPrice: '₹4999',
                  discount: "50% OFF",
                ),
                SizedBox(width: 10),
                _buildHorizontalProductCard(
                  image: 'assests/mask_group.png',
                  title: "Watch",
                  description: "Neque porro quisquam est qui dolorem ipsum quia",
                  price: '₹10890',
                  oldPrice: '₹15499',
                  discount: "30% OFF",
                ),
              ],
            ),
          ),
          SizedBox(height: 20),

          // Sponsored Section
          Text(
            "Sponsored",
            style: Theme.of(context).textTheme.titleLarge,
          ),
          SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assests/offer.png', // update the path if necessary
              fit: BoxFit.cover,
              height: 180,
            ),
          ),
          SizedBox(height: 20),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.pinkAccent,
        unselectedItemColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Wishlist'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Setting'),
        ],
      ),
    );
  }

  Widget _buildHorizontalProductCard({
    required String image,
    required String title,
    required String description,
    required String price,
    required String oldPrice,
    required String discount,
  }) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/productDetail'),
      child: Container(
        width: 160,
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                image,
                height: 100,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 4),
            Text(
              description,
              style: TextStyle(color: Colors.grey, fontSize: 11),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 6),
            Row(
              children: [
                Text(
                  price,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                SizedBox(width: 4),
                Text(
                  oldPrice,
                  style: TextStyle(
                    decoration: TextDecoration.lineThrough,
                    color: Colors.grey,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
            SizedBox(height: 2),
            Text(
              discount,
              style: TextStyle(color: Colors.red, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
