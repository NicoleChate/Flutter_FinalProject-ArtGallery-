import 'package:flutter/material.dart';
import 'bottom_nav.dart';

class GalleryPage extends StatelessWidget {
  const GalleryPage({Key? key}) : super(key: key);

  final List<Map<String, String>> artworks = const [
    {
      'title': 'Starry Night',
      'artist': 'Van Gogh',
      'image': 'assets/starry.jpg',
      'description': "“The Starry Night” is one of Vincent van Gogh’s most famous masterpieces..."
    },
    {
      'title': 'Mona Lisa',
      'artist': 'Da Vinci',
      'image': 'assets/monalisa.jpg',
      'description': "The “Mona Lisa” is Leonardo da Vinci’s world-famous portrait known for its mysterious smile..."
    },
    {
      'title': 'The Scream',
      'artist': 'Munch',
      'image': 'assets/scream.jpg',
      'description': "“The Scream” by Edvard Munch is a powerful expression of fear and anxiety..."
    },
    {
      'title': 'The Persistence of Memory',
      'artist': 'Salvador Dali',
      'image': 'assets/The_Persistence_of_Memory.jpg',
      'description': "This surreal masterpiece by Salvador Dali features melting clocks and a dreamlike landscape..."
    },
    {
      'title': 'Girl with a Pearl Earring',
      'artist': 'Johannes Vermeer',
      'image': 'assets/Girl_with_a_Pearl_Earring.jpg',
      'description': "Vermeer’s famous portrait of a young girl wearing a pearl earring..."
    },
    {
      'title': 'Guernica',
      'artist': 'Pablo Picasso',
      'image': 'assets/PicassoGuernica.jpg',
      'description': "Picasso’s anti-war mural showing the tragedies of war in abstract black and white forms..."
    },
    {
      'title': 'American Gothic',
      'artist': 'Grant Wood',
      'image': 'assets/American_Gothic.jpg',
      'description': "The iconic painting of a farmer and his daughter standing in front of a Gothic-style house..."
    },
    {
      'title': 'The Birth of Venus',
      'artist': 'Sandro Botticelli',
      'image': 'assets/TheBirth.jpg',
      'description': "Botticelli’s famous painting depicting the goddess Venus emerging from the sea on a shell..."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Gallery")),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: artworks.length,
        itemBuilder: (context, index) {
          final art = artworks[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 10),
            child: ListTile(
              leading: Image.asset(art['image']!, width: 60, height: 60),
              title: Text(art['title']!),
              subtitle: Text(art['artist']!),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.pushNamed(
                  context,
                  '/details',
                  arguments: art,
                );
              },
            ),
          );
        },
      ),
      bottomNavigationBar: buildBottomNav(context),
    );
  }
}  