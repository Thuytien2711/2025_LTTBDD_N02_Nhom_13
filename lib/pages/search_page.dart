import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../models/song.dart';
import '../models/playlist.dart';
import '../localization/localization.dart';
import '../widgets/song_tile.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String _query = '';
  final TextEditingController _controller = TextEditingController();

  final List<_GenreItem> _genres = const [
    _GenreItem('Chill', 'https://picsum.photos/id/1011/400/400'),
    _GenreItem('Workout', 'https://picsum.photos/id/1025/400/400'),
    _GenreItem('Top Hits', 'https://picsum.photos/id/1035/400/400'),
    _GenreItem('Focus', 'https://picsum.photos/id/1059/400/400'),
    _GenreItem('Party', 'https://picsum.photos/id/1069/400/400'),
    _GenreItem('Acoustic', 'https://picsum.photos/id/1073/400/400'),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<Song> _filterSongs(List<Song> songs, String q) {
    if (q.isEmpty) return [];
    final lower = q.toLowerCase();
    return songs.where((s) {
      return s.title.toLowerCase().contains(lower) ||
          s.artist.toLowerCase().contains(lower);
    }).toList();
  }

  List<Playlist> _filterPlaylists(List<Playlist> playlists, String q) {
    if (q.isEmpty) return [];
    final lower = q.toLowerCase();
    return playlists.where((p) {
      return p.title.toLowerCase().contains(lower);
    }).toList();
  }

  void _showAddToPlaylistSheet(BuildContext context, Song song) {
    final appState = context.read<AppState>();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black.withOpacity(0.9),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              height: 4,
              width: 40,
              decoration: BoxDecoration(
                color: Colors.white38,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Text(
                "Add to Playlist",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Divider(color: Colors.white10),
            ...appState.playlists.map((p) {
              return ListTile(
                title: Text(
                  p.title,
                  style: const TextStyle(color: Colors.white),
                ),
                trailing: const Icon(Icons.add, color: Color(0xFF1DB954)),
                onTap: () {
                  if (!p.songs.contains(song)) {
                    p.songs.add(song);
                  }
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('"${song.title}" added to "${p.title}"'),
                      duration: const Duration(seconds: 2),
                      backgroundColor: Colors.greenAccent,
                    ),
                  );
                },
              );
            }).toList(),
            const SizedBox(height: 12),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final songs = appState.songs;
    final playlists = appState.playlists;
    final filteredSongs = _filterSongs(songs, _query);
    final filteredPlaylists = _filterPlaylists(playlists, _query);

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1DB954), Color(0xFF121212)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              children: [
                // 🔍 Thanh tìm kiếm
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 48,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white10),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.search, color: Colors.white70),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextField(
                                controller: _controller,
                                onChanged: (val) => setState(() {
                                  _query = val.trim();
                                }),
                                style: const TextStyle(color: Colors.white),
                                decoration: InputDecoration(
                                  hintText: t(context, 'search_hint'),
                                  hintStyle: const TextStyle(
                                    color: Colors.white54,
                                    fontSize: 14,
                                  ),
                                  border: InputBorder.none,
                                  isDense: true,
                                  contentPadding: EdgeInsets.zero,
                                ),
                              ),
                            ),
                            if (_query.isNotEmpty)
                              GestureDetector(
                                onTap: () {
                                  _controller.clear();
                                  setState(() => _query = '');
                                },
                                child: const Icon(
                                  Icons.close,
                                  color: Colors.white54,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (_query.isNotEmpty && filteredSongs.isNotEmpty) ...[
                          Text(
                            t(context, 'songs'),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Column(
                            children: filteredSongs.map((s) {
                              return SongTile(
                                song: s,
                                onAdd: () =>
                                    _showAddToPlaylistSheet(context, s),
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 16),
                        ],

                        if (_query.isNotEmpty &&
                            filteredPlaylists.isNotEmpty) ...[
                          Text(
                            t(context, 'playlists'),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          SizedBox(
                            height: 210,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: filteredPlaylists.length,
                              itemBuilder: (context, idx) {
                                final p = filteredPlaylists[idx];
                                return GestureDetector(
                                  onTap: () {
                                    Navigator.pushNamed(
                                      context,
                                      '/playlistDetail',
                                      arguments: p,
                                    );
                                  },
                                  child: Container(
                                    width: 160,
                                    margin: const EdgeInsets.only(right: 12),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          child: Image.network(
                                            p.imageUrl,
                                            height: 140,
                                            width: 160,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          p.title,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        Text(
                                          '${p.songs.length} ${t(context, 'songs').toLowerCase()}',
                                          style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 12,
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

                        if (_query.isNotEmpty &&
                            filteredSongs.isEmpty &&
                            filteredPlaylists.isEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 40),
                            child: Center(
                              child: Text(
                                '${t(context, 'no_results')} "$_query"',
                                style: const TextStyle(color: Colors.white54),
                              ),
                            ),
                          ),

                        if (_query.isEmpty) ...[
                          Text(
                            t(context, 'trending_genres'),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: _genres.length,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisSpacing: 12,
                                  crossAxisSpacing: 12,
                                  childAspectRatio: 3.4,
                                ),
                            itemBuilder: (context, index) {
                              final g = _genres[index];
                              return _GenreCard(genre: g);
                            },
                          ),
                          const SizedBox(height: 18),
                          Text(
                            t(context, 'suggested_playlists'),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 210,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: playlists.length,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 2,
                              ),
                              itemBuilder: (context, idx) {
                                final p = playlists[idx];
                                return GestureDetector(
                                  onTap: () {
                                    Navigator.pushNamed(
                                      context,
                                      '/playlistDetail',
                                      arguments: p,
                                    );
                                  },
                                  child: Container(
                                    width: 160,
                                    margin: const EdgeInsets.only(right: 12),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          child: Image.network(
                                            p.imageUrl,
                                            height: 140,
                                            width: 160,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          p.title,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        Text(
                                          '${p.songs.length} ${t(context, 'songs').toLowerCase()}',
                                          style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 24),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GenreCard extends StatelessWidget {
  final _GenreItem genre;
  const _GenreCard({required this.genre});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        final searchState = context.findAncestorStateOfType<_SearchPageState>();
        if (searchState != null) {
          searchState._controller.text = genre.title;
          searchState.setState(() => searchState._query = genre.title);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF1DB954), Color(0xFF0D6E3F)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                genre.image,
                width: 48,
                height: 48,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              genre.title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GenreItem {
  final String title;
  final String image;
  const _GenreItem(this.title, this.image);
}
