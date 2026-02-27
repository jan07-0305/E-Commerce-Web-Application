import 'package:flutter/material.dart';

class PaymentScreen extends StatefulWidget {
  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String? _selectedMethod = 'Visa';
  int _currentIndex = 2;

  void _onItemTapped(int index) {
    setState(() => _currentIndex = index);
    switch (index) {
      case 0:
        Navigator.pushNamed(context, '/');
        break;
      case 1:
        Navigator.pushNamed(context, '/wishlist');
        break;
      case 2:
        break;
      case 3:
        Navigator.pushNamed(context, '/search');
        break;
      case 4:
        Navigator.pushNamed(context, '/settings');
        break;
    }
  }

  Widget paymentOptionTile(String method, String imagePath, String maskedCard) {
    bool isSelected = _selectedMethod == method;
    return GestureDetector(
      onTap: () => setState(() => _selectedMethod = method),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        margin: EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: isSelected ? Colors.pinkAccent : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Image.asset(imagePath, width: 40, height: 40),
            SizedBox(width: 16),
            Expanded(
              child: Text(maskedCard, style: TextStyle(fontSize: 16)),
            ),
            if (isSelected) Icon(Icons.check_circle, color: Colors.pinkAccent),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Checkout", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Order", style: TextStyle(fontSize: 16, color: Colors.black54)),
            SizedBox(height: 4),
            Text("₹ 7,000", style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text("Shipping", style: TextStyle(fontSize: 16, color: Colors.black54)),
            SizedBox(height: 4),
            Text("₹ 30", style: TextStyle(fontSize: 18)),
            Divider(height: 30),
            Text("Total", style: TextStyle(fontSize: 16, color: Colors.black54)),
            SizedBox(height: 4),
            Text("₹ 7,030", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 30),

            Text("Payment", style: Theme.of(context).textTheme.titleMedium),
            SizedBox(height: 10),

            paymentOptionTile("Visa", "assests/visa.png", "**** **** **** 2109"),
            paymentOptionTile("PayPal", "assests/paypal.png", "PayPal Wallet"),
            paymentOptionTile("Maestro", "assests/maestro.png", "**** **** **** 5624"),
            paymentOptionTile("Apple", "assests/apple.png", "Apple Pay"),

            Spacer(),

            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/paymentSuccess'); // ✅ Navigates to payment success
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                minimumSize: Size(double.infinity, 50),
              ),
              child: Text("Continue"),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.pinkAccent,
        unselectedItemColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Wishlist'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}
