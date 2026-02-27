import 'package:flutter/material.dart';

class WishlistScreen extends StatefulWidget {
  @override
  _WishlistScreenState createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  int _currentIndex = 1;

  void _onItemTapped(int index) {
    switch (index) {
      case 0:
        Navigator.pushNamed(context, '/');
        break;
      case 1:
        break;
      case 2:
        Navigator.pushNamed(context, '/shoppingBag');
        break;
      case 3:
        Navigator.pushNamed(context, '/search');
        break;
      case 4:
        Navigator.pushNamed(context, '/settings');
        break;
    }
  }

  final List<Map<String, dynamic>> wishlistItems = [
    {
      'name': 'Black Winter',
      'brand': 'Casual cotton-padded jacket',
      'image': 'assests/unsplash_oVnXXmDNi0.png',
      'price': '₹499',
      'rating': 4.1,
      'reviews': '5,870',
    },
    {
      'name': 'Starry Shirt',
      'brand': 'Printed Shirt 100% Cotton',
      'image': 'assests/unsplash_sk2_9dkqo (1).png',
      'price': '₹999',
      'rating': 4.5,
      'reviews': '102,546',
    },
    {
      'name': 'Black Dress',
      'brand': 'Sexy Chain Short Dress',
      'image': 'assests/unsplash_y.png',
      'price': '₹2,000',
      'rating': 4.7,
      'reviews': '3,211',
    },
    {
      'name': 'Pink Embroidered',
      'brand': 'Rose Pink Tiered Maxi',
      'image': 'assests/unsplash_dd.png',
      'price': '₹1,399',
      'rating': 4.4,
      'reviews': '1,782',
    },
    {
      'name': 'Nike Sneakers',
      'brand': 'Nike Sports',
      'image': 'assests/unsplash_yy.png',
      'price': '₹10,290',
      'rating': 4.8,
      'reviews': '4,765',
    },
    {
      'name': 'RealMe Phone',
      'brand': '@realMe',
      'image': 'assests/unsplash_pp.png',
      'price': '₹15,999',
      'rating': 4.4,
      'reviews': '17,872',
    },
    {
      'name': 'Flare Dress',
      'brand': 'Trends',
      'image': 'assests/unsplash_ff.png',
      'price': '₹3,999',
      'rating': 4.9,
      'reviews': '1,876',
    },
    {
      'name': 'Denim Dress',
      'brand': 'Intimacy',
      'image': 'assests/unsplash_vv.png',
      'price': '₹5,999',
      'rating': 4.3,
      'reviews': '1,122',
    },
    {
      'name': 'Jordan Stay',
      'brand': 'Puma',
      'image': 'assests/image_xx.png',
      'price': '₹4,699',
      'rating': 4.8,
      'reviews': '1,999',
    },
  ];

  Widget _buildRating(double rating, String reviews) {
    int fullStars = rating.floor();
    bool hasHalf = (rating - fullStars) >= 0.5;

    return Row(
      children: [
        ...List.generate(5, (index) {
          if (index < fullStars) return Icon(Icons.star, color: Colors.amber, size: 14);
          if (index == fullStars && hasHalf) return Icon(Icons.star_half, color: Colors.amber, size: 14);
          return Icon(Icons.star_border, color: Colors.amber, size: 14);
        }),
        SizedBox(width: 4),
        Text('($reviews)', style: TextStyle(fontSize: 12, color: Colors.grey[600])),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Wishlist'),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_bag),
            onPressed: () => Navigator.pushNamed(context, '/shoppingBag'),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 5),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search any Product...',
                prefixIcon: Icon(Icons.search),
                suffixIcon: Icon(Icons.mic_none),
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('52,082+ Items', style: TextStyle(fontWeight: FontWeight.bold)),
                Row(
                  children: [
                    Icon(Icons.sort, size: 18),
                    SizedBox(width: 4),
                    Text('Sort'),
                    SizedBox(width: 16),
                    Icon(Icons.filter_alt_outlined, size: 18),
                    SizedBox(width: 4),
                    Text('Filter'),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(12),
              itemCount: wishlistItems.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.68,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final item = wishlistItems[index];
                return GestureDetector(
                  onTap: () => Navigator.pushNamed(context, '/productDetail'),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 4)],
                    ),
                    padding: EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            item['image'],
                            height: 120,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(item['name'], style: TextStyle(fontWeight: FontWeight.bold)),
                        Text(
                          item['brand'],
                          style: TextStyle(color: Colors.grey[600], fontSize: 12),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 4),
                        Text(item['price'], style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                        SizedBox(height: 4),
                        _buildRating(item['rating'], item['reviews']),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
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
}
