import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SpotifyScreen(),
    );
  }
}

class SpotifyScreen extends StatelessWidget {
  const SpotifyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              // TOPO
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.search, size: 28),
                  Row(
                    children: const [
                      Icon(
                        Icons.music_note,
                        color: Colors.green,
                      ),
                      SizedBox(width: 4),
                      Text(
                        'Spotify',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  const Icon(Icons.more_vert, size: 28),
                ],
              ),

              const SizedBox(height: 25),

              // BANNER
              Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                ),
                clipBehavior: Clip.hardEdge,
                child: Stack(
                  children: [
                    Image.asset(
                      'assets/bilieamarela.png',
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),

                    Container(
                      padding: const EdgeInsets.all(15),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'New Album',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Happier Than\nEver',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Billie Eilish',
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // MENU
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MenuItem(text: 'News', selected: true),
                  MenuItem(text: 'Video'),
                  MenuItem(text: 'Artists'),
                  MenuItem(text: 'Podcast'),
                ],
              ),

              const SizedBox(height: 25),

              // CARDS DE MÚSICA
              SizedBox(
                height: 180,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    musicCard(
                      image: 'assets/billieverde.png',
                      title: 'Bad Guy',
                      artist: 'Billie Eilish',
                    ),

                    const SizedBox(width: 15),

                    musicCard(
                      image: 'assets/drake.png',
                      title: 'Scorpion',
                      artist: 'Drake',
                    ),

                    const SizedBox(width: 15),

                    musicCard(
                      image: 'assets/billiecama.png',
                      title: 'When We All Fall Asleep',
                      artist: 'Billie Eilish',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // PLAYLIST
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'Playlist',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'See More',
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              playlistTile(
                title: 'As It Was',
                artist: 'Harry Styles',
                time: '5:33',
              ),

              playlistTile(
                title: 'God Did',
                artist: 'DJ Khaled',
                time: '3:43',
              ),
            ],
          ),
        ),
      ),

      // MENU INFERIOR
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: '',
          ),
        ],
      ),
    );
  }

  Widget musicCard({
    required String image,
    required String title,
    required String artist,
  }) {
    return SizedBox(
      width: 130,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(25),
            child: Image.asset(
              image,
              height: 140,
              width: 130,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          Text(
            artist,
            style: const TextStyle(
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget playlistTile({
    required String title,
    required String artist,
    required String time,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: Colors.grey.shade300,
        child: const Icon(Icons.play_arrow),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(artist),
      trailing: SizedBox(
        width: 80,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(time),
            const Icon(Icons.favorite_border),
          ],
        ),
      ),
    );
  }
}

class MenuItem extends StatelessWidget {
  final String text;
  final bool selected;

  const MenuItem({
    super.key,
    required this.text,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          text,
          style: TextStyle(
            fontSize: 18,
            color: selected ? Colors.black : Colors.grey,
            fontWeight:
                selected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        if (selected)
          Container(
            margin: const EdgeInsets.only(top: 5),
            width: 35,
            height: 3,
            color: Colors.green,
          ),
      ],
    );
  }
}