import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchCtrl = TextEditingController();
  List<Map<String, String>> filteredSongs = [];

  final List<Map<String, String>> songs = const [
    // Rico Blanco songs
    {
      'title': 'Antukin',
      'artist': 'Rico Blanco',
      'musicUrl': 'assets/songs/Antukin (Lyrics) - Rico Blanco.mp3',
      'lyricsUrl': 'assets/lyrics/antukin.txt',
      'imageUrl': 'assets/images/antukin.jpg',
    },
    {
      'title': 'Balisong',
      'artist': 'Rico Blanco',
      'musicUrl': 'assets/songs/BALISONG (LYRICS) - RICO BLANCO.mp3',
      'lyricsUrl': 'assets/lyrics/balisong.txt',
      'imageUrl': 'assets/images/balisong.jpg',
    },
    {
      'title': 'Youll Be Safe Here',
      'artist': 'Rico Blanco',
      'musicUrl': 'assets/songs/Rico Blanco - Youll Be Safe Here (Lyrics).mp3',
      'lyricsUrl': 'assets/lyrics/youll_be_safe_here.txt',
      'imageUrl': 'assets/images/youll_be_safe_here.jpg',
    },
    {
      'title': 'Your Universe',
      'artist': 'Rico Blanco',
      'musicUrl': 'assets/songs/Your Universe (Lyrics) - Rico Blanco.mp3',
      'lyricsUrl': 'assets/lyrics/your_universe.txt',
      'imageUrl': 'assets/images/your_universe.jpg',
    },
    {
      'title': 'Wag Mong Aminin',
      'artist': 'Rico Blanco',
      'musicUrl': 'assets/songs/Rico Blanco - Wag Mong Aminin (Official Lyric Video).mp3',
      'lyricsUrl': 'assets/lyrics/wag_mong_aminin.txt',
      'imageUrl': 'assets/images/wag_mong_aminin.jpg',
    },
    // FRANCO songs
    {
      'title': 'Aurora Sunrise',
      'artist': 'FRANCO',
      'musicUrl': 'assets/songs/Franco - Aurora Sunrise (Lyrics).mp3',
      'lyricsUrl': 'assets/lyrics/aurora_sunrise.txt',
      'imageUrl': 'assets/images/aurora_sunrise.jpg',
    },
    {
      'title': 'Better Days',
      'artist': 'FRANCO',
      'musicUrl': 'assets/songs/Franco - Better Days (Lyrics).mp3',
      'lyricsUrl': 'assets/lyrics/better_days.txt',
      'imageUrl': 'assets/images/better_days.jpg',
    },
    {
      'title': 'Castaway',
      'artist': 'FRANCO',
      'musicUrl': 'assets/songs/Castaway Lyric Video - Franco.mp3',
      'lyricsUrl': 'assets/lyrics/castaway.txt',
      'imageUrl': 'assets/images/castaway.jpg',
    },
    {
      'title': 'Lost In Your Universe',
      'artist': 'FRANCO',
      'musicUrl': 'assets/songs/Franco - Lost In Your Universe (Lyrics).mp3',
      'lyricsUrl': 'assets/lyrics/lost_in_your_universe.txt',
      'imageUrl': 'assets/images/lost_in_your_universe.jpg',
    },
    {
      'title': 'Song For The Suspect',
      'artist': 'FRANCO',
      'musicUrl': 'assets/songs/Song For The Suspect Lyric Video - Franco.mp3',
      'lyricsUrl': 'assets/lyrics/song_for_the_suspect.txt',
      'imageUrl': 'assets/images/song_for_the_suspect.jpg',
    },
    // TONEEJAY songs
    {
      'title': '711',
      'artist': 'TONEEJAY',
      'musicUrl': 'assets/songs/TONEEJAY - 711 (Official Lyric Video).mp3',
      'lyricsUrl': 'assets/lyrics/711.txt',
      'imageUrl': 'assets/images/711.jpg',
    },
    {
      'title': 'Innerchild',
      'artist': 'TONEEJAY',
      'musicUrl': 'assets/songs/TONEEJAY - Inner Child (Official Lyric Video).mp3',
      'lyricsUrl': 'assets/lyrics/innerchild.txt',
      'imageUrl': 'assets/images/inner_child.jpg',
    },
    {
      'title': 'Aurora',
      'artist': 'TONEEJAY',
      'musicUrl': 'assets/songs/TONEEJAY - Aurora (Official Lyric Video).mp3',
      'lyricsUrl': 'assets/lyrics/aurora.txt',
      'imageUrl': 'assets/images/aurora.jpg',
    },
    {
      'title': 'This Feeling',
      'artist': 'TONEEJAY',
      'musicUrl': 'assets/songs/TONEEJAY - This Feeling (Official Lyric Video).mp3',
      'lyricsUrl': 'assets/lyrics/this_feeling.txt',
      'imageUrl': 'assets/images/this_feeling.jpg',
    },
    {
      'title': 'Lumang Kaibigan',
      'artist': 'TONEEJAY',
      'musicUrl': 'assets/songs/TONEEJAY - Lumang Kaibigan (Official Lyric Video).mp3',
      'lyricsUrl': 'assets/lyrics/lumang_kaibigan.txt',
      'imageUrl': 'assets/images/lumang_kaibigan.jpg',
    },
    
  ];

  @override
  void initState() {
    super.initState();
    filteredSongs = songs;
    _searchCtrl.addListener(_searchSongs);
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _searchSongs() {
    final query = _searchCtrl.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        filteredSongs = songs;
      } else {
        filteredSongs = songs
            .where((song) =>
                song['title']!.toLowerCase().contains(query) ||
                song['artist']!.toLowerCase().contains(query))
            .toList();
      }
    });
  }

  List<Map<String, String>> filterSongs(String artist) {
    return filteredSongs.where((song) => song['artist'] == artist).toList();
  }

  Widget buildHorizontalSongList(String artist) {
    final albumSongs = filterSongs(artist);
    if (albumSongs.isEmpty) return const SizedBox();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Text(
            artist,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: 180,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: albumSongs.length,
            itemBuilder: (context, index) {
              final song = albumSongs[index];
              return GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, '/lyrics', arguments: {
                    'songs': albumSongs,
                    'index': index,
                  });
                },
                child: Container(
                  width: 140,
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E1E1E),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius:
                            const BorderRadius.vertical(top: Radius.circular(12)),
                        child: song['imageUrl'] != null
                            ? Image.asset(
                                song['imageUrl']!,
                                width: 140,
                                height: 120,
                                fit: BoxFit.cover,
                              )
                            : Container(
                                width: 140,
                                height: 120,
                                color: Colors.grey[300],
                                child: const Icon(Icons.music_note_rounded, size: 40),
                              ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(6.0),
                        child: Text(
                          song['title'] ?? 'Unknown',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6.0),
                        child: Text(
                          song['artist'] ?? 'Unknown Artist',
                          style: TextStyle(
                            color: Colors.grey[400],
                            fontSize: 12,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final artists = ['Rico Blanco', 'FRANCO', 'TONEEJAY'];
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'My Playlist',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextField(
                controller: _searchCtrl,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Search songs or artists',
                  hintStyle: TextStyle(color: Colors.grey[400]),
                  prefixIcon: const Icon(Icons.search, color: Colors.white70),
                  filled: true,
                  fillColor: const Color(0xFF1E1E1E),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            // Albums
            ...artists.map((artist) => buildHorizontalSongList(artist)).toList(),
          ],
        ),
      ),
    );
  }
}
