// address_details_screen.dart
import 'package:flutter/material.dart';

class AddressScreen extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Checkout")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundImage: AssetImage('assets/avatar.png'), // 👈 add image
              ),
              SizedBox(height: 16),
              Text("Personal Details", style: Theme.of(context).textTheme.titleMedium),

              TextFormField(decoration: InputDecoration(labelText: 'Email')),
              TextFormField(decoration: InputDecoration(labelText: 'Password'), obscureText: true),
              TextFormField(decoration: InputDecoration(labelText: 'Address Line')),
              TextFormField(decoration: InputDecoration(labelText: 'Postcode')),
              TextFormField(decoration: InputDecoration(labelText: 'City')),
              TextFormField(decoration: InputDecoration(labelText: 'Country')),

              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/cart'),
                child: Text("Continue"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
