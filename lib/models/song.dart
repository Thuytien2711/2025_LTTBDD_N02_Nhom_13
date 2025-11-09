class Song {
  final String title;
  final String artist;
  final String url;
  final Duration duration;
  final String imageUrl;

  const Song({
    required this.title,
    required this.artist,
    required this.url,
    required this.duration,
    this.imageUrl = 'https://picsum.photos/400',
  });
}
