import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class SettingsScreen extends StatelessWidget {
  Future<Map<String, dynamic>> _getLatestUser() async {
    final prefs = await SharedPreferences.getInstance();
    final usersList = prefs.getStringList('users') ?? [];
    if (usersList.isNotEmpty) {
      return jsonDecode(usersList.last);
    }
    return {};
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Settings")),
      body: FutureBuilder(
        future: _getLatestUser(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
          final user = snapshot.data as Map<String, dynamic>;
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Welcome, ${user['username']}"),
                Text("Location: ${user['city']}, ${user['state']}"),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text("Back"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
