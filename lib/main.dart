import 'package:flutter/material.dart';
import 'homepage.dart';
import 'gallerypage.dart';
import 'detailspage.dart';
import 'aboutpage.dart';

void main() {
  runApp(const ArtGalleryApp());
}

class ArtGalleryApp extends StatelessWidget {
  const ArtGalleryApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Art Gallery',
      theme: ThemeData(primarySwatch: Colors.teal),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/gallery': (context) => const GalleryPage(),
        '/details': (context) => const DetailsPage(),
        '/about': (context) => const AboutPage(),
      },
    );
  }
}
