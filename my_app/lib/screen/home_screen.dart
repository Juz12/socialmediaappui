import 'package:flutter/material.dart';
import 'package:my_app/drawer/drawer_menu.dart';
import 'package:my_app/searchbar/search_bar.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Anime Manga Reader'),
      ),
      drawer: DrawerMenu(),
      body: Column(
        children: [
          SearchBar(), // our search bar
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  MangaCard(
                    title: "Naruto",
                    imageUrl: "https://i.imgur.com/C5EhXD4.jpeg",
                  ),
                  MangaCard(
                    title: "One Piece",
                    imageUrl:
                    "https://static.wikia.nocookie.net/animeandmangauniverse/images/7/72/Monkey_D._Luffy_Manga_Pre_Timeskip_Infobox.png/revision/latest?cb=20131017144012",
                  ),
                  MangaCard(
                    title: "Attack On Titan",
                    imageUrl:
                    "https://m.media-amazon.com/images/I/91k+L3q+25L._AC_UF1000,1000_QL80_.jpg",
                  ),
                  // Add more
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
class MangaCard extends StatelessWidget {
  final String title;
  final String imageUrl;

  MangaCard({required this.title, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10),
      child: Column(
        children: [
          Image.network(imageUrl),
          SizedBox(height: 5),
          Text(
            title,
            style: TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }
}