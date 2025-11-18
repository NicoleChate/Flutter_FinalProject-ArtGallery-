import 'package:flutter/material.dart';
import 'bottom_nav.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(title: const Text("ArtGallery")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.palette, size: 120, color: Colors.teal),
              const SizedBox(height: 20),
              const Text(
                "Welcome to ArtGallery!",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Text(
                "Explore iconic artworks and learn about their history.",
                style: TextStyle(fontSize: 16, height: 1.5),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                icon: const Icon(Icons.photo_library),
                label: const Text("Explore Gallery"),
                onPressed: () => Navigator.pushNamed(context, '/gallery'),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: buildBottomNav(context),
    );
  }
}  