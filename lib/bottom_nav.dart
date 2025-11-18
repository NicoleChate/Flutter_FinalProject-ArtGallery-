import 'package:flutter/material.dart';

BottomAppBar buildBottomNav(BuildContext context) {
  return BottomAppBar(
    color: Colors.teal.shade700,
    child: SizedBox(
      height: 60,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            icon: const Icon(Icons.home, color: Colors.white),
            onPressed: () => Navigator.pushNamed(context, '/'),
          ),
          IconButton(
            icon: const Icon(Icons.photo_library, color: Colors.white),
            onPressed: () => Navigator.pushNamed(context, '/gallery'),
          ),
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.white),
            onPressed: () => Navigator.pushNamed(context, '/about'),
          ),
        ],
      ),
    ),
  );
}
