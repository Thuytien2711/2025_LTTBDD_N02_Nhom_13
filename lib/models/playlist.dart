import 'song.dart';

class Playlist {
  final String id;
  final String title;
  final List<Song> songs;
  final String imageUrl;

  const Playlist({
    required this.id,
    required this.title,
    required this.songs,
    this.imageUrl = 'https://picsum.photos/id/237/400/400',
  });
}

final List<Playlist> samplePlaylists = [
  Playlist(
    id: '1',
    title: "Today's Top Hits",
    songs: [
      Song(
        title: 'Shape of You',
        artist: 'Ed Sheeran',
        url: 'https://samplelib.com/lib/preview/mp3/sample-3s.mp3',
        duration: Duration(seconds: 3),
        imageUrl: 'https://picsum.photos/id/1011/400/400',
      ),
      Song(
        title: 'Believer',
        artist: 'Imagine Dragons',
        url: 'https://samplelib.com/lib/preview/mp3/sample-6s.mp3',
        duration: Duration(seconds: 6),
        imageUrl: 'https://picsum.photos/id/1025/400/400',
      ),
    ],
    imageUrl: 'https://picsum.photos/id/1003/400/400',
  ),
  Playlist(
    id: '2',
    title: "Chill Vibes",
    songs: [
      Song(
        title: 'Levitating',
        artist: 'Dua Lipa',
        url: 'https://samplelib.com/lib/preview/mp3/sample-9s.mp3',
        duration: Duration(seconds: 9),
        imageUrl: 'https://picsum.photos/id/1035/400/400',
      ),
    ],
    imageUrl: 'https://picsum.photos/id/1038/400/400',
  ),
  Playlist(
    id: '3',
    title: "Workout Mix",
    songs: [
      Song(
        title: 'Thunder',
        artist: 'Imagine Dragons',
        url: 'https://samplelib.com/lib/preview/mp3/sample-12s.mp3',
        duration: Duration(seconds: 12),
        imageUrl: 'https://picsum.photos/id/1059/400/400',
      ),
      Song(
        title: 'Blinding Lights',
        artist: 'The Weeknd',
        url: 'https://samplelib.com/lib/preview/mp3/sample-15s.mp3',
        duration: Duration(seconds: 15),
        imageUrl: 'https://picsum.photos/id/1069/400/400',
      ),
    ],
    imageUrl: 'https://picsum.photos/id/1063/400/400',
  ),
];
