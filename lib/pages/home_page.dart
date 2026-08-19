import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../app_state.dart';
import '../widgets/liquid_glass.dart';
import '../widgets/mini_player.dart';
import '../widgets/song_tile.dart';
import 'now_playing_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.state,
  });

  final AppState state;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;

  // Controls the Liquid Glass search field.
  bool showSearch = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.state,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: const Color(0xFF0B0717),
          body: Stack(
            children: [
              const _Background(),

              SafeArea(
                child: Column(
                  children: [
                    Expanded(
                      child: _content(),
                    ),

                    // Mini player
                    if (widget.state.currentSong != null)
                      MiniPlayer(
                        state: widget.state,
                        onOpen: () {
                          Navigator.of(context).push(
                            CupertinoPageRoute(
                              builder: (_) => NowPlayingPage(
                                state: widget.state,
                              ),
                            ),
                          );
                        },
                      ),

                    // Bottom Liquid Glass navigation
                    _navBar(),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // CONTENT
  // ---------------------------------------------------------------------------

  Widget _content() {
    switch (tab) {
      case 1:
        return _favorites();

      case 2:
        return _playlist();

      default:
        return _library();
    }
  }

  // ---------------------------------------------------------------------------
  // LIBRARY
  // ---------------------------------------------------------------------------

  Widget _library() {
    final songs = widget.state.filteredSongs;

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        const SliverToBoxAdapter(
          child: SizedBox(height: 16),
        ),

        // Header
        SliverToBoxAdapter(
          child: _header(),
        ),

        // Search field
        if (showSearch)
          SliverToBoxAdapter(
            child: _search(),
          ),

        // Hero card
        SliverToBoxAdapter(
          child: _hero(),
        ),

        // Library title
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            16,
            22,
            16,
            16,
          ),
          sliver: SliverToBoxAdapter(
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'All Songs',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),

                CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: widget.state.importFiles,
                  child: const Icon(
                    CupertinoIcons.cloud_upload,
                    color: Colors.white70,
                    size: 25,
                  ),
                ),
              ],
            ),
          ),
        ),

        // Songs
        if (songs.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Text(
                'No songs found',
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 17,
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            sliver: SliverList.builder(
              itemCount: songs.length,
              itemBuilder: (context, index) {
                final song = songs[index];

                return SongTile(
                  song: song,
                  selected:
                  widget.state.currentSong?.id == song.id,
                  favorite: widget.state.isFavorite(song),
                  onTap: () {
                    widget.state.play(song);
                  },
                  onFavorite: () {
                    widget.state.toggleFavorite(song);
                  },
                  onAdd: () {
                    widget.state.addToPlaylist(song);
                  },
                );
              },
            ),
          ),

        const SliverToBoxAdapter(
          child: SizedBox(height: 40),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // FAVORITES
  // ---------------------------------------------------------------------------

  Widget _favorites() {
    return _simpleList(
      'Favorites',
      widget.state.favorites,
    );
  }

  // ---------------------------------------------------------------------------
  // PLAYLIST
  // ---------------------------------------------------------------------------

  Widget _playlist() {
    return _simpleList(
      'My Playlist',
      widget.state.playlist,
    );
  }

  // ---------------------------------------------------------------------------
  // SIMPLE LIST
  // ---------------------------------------------------------------------------

  Widget _simpleList(
      String title,
      List songs,
      ) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              20,
              28,
              20,
              24,
            ),
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),

        if (songs.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Text(
                'Nothing here yet',
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 17,
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            sliver: SliverList.builder(
              itemCount: songs.length,
              itemBuilder: (context, index) {
                final song = songs[index];

                return SongTile(
                  song: song,
                  selected:
                  widget.state.currentSong?.id == song.id,
                  favorite: widget.state.isFavorite(song),
                  onTap: () {
                    widget.state.play(song);
                  },
                  onFavorite: () {
                    widget.state.toggleFavorite(song);
                  },
                  onAdd: () {
                    widget.state.addToPlaylist(song);
                  },
                );
              },
            ),
          ),

        const SliverToBoxAdapter(
          child: SizedBox(height: 40),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // HEADER
  // ---------------------------------------------------------------------------

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        20,
        10,
        20,
        16,
      ),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              'Library',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),

          // Top-right + button
          _GlassCircleButton(
            icon: CupertinoIcons.add,
            size: 50,
            onPressed: widget.state.importFiles,
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // SEARCH
  // ---------------------------------------------------------------------------

  Widget _search() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        16,
        0,
        16,
        16,
      ),
      child: LiquidGlass(
        radius: 20,
        opacity: 0.20,
        child: Container(
          height: 52,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withValues(
                alpha: 0.20,
              ),
              width: 1,
            ),
          ),
          child: CupertinoSearchTextField(
            backgroundColor: Colors.transparent,
            borderRadius: BorderRadius.circular(20),
            placeholder: 'Search songs, artists, albums',
            placeholderStyle: const TextStyle(
              color: Colors.white54,
              fontSize: 15,
            ),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
            ),
            prefixIcon: const Icon(
              CupertinoIcons.search,
              color: Colors.white70,
              size: 20,
            ),
            suffixIcon: const Icon(
              CupertinoIcons.xmark_circle_fill,
              color: Colors.white54,
              size: 19,
            ),
            onChanged: widget.state.setQuery,
            onSubmitted: (_) {},
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // HERO
  // ---------------------------------------------------------------------------

  Widget _hero() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        16,
        4,
        16,
        0,
      ),
      child: LiquidGlass(
        radius: 28,
        opacity: 0.20,
        child: Container(
          height: 180,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: Colors.white.withValues(
                alpha: 0.15,
              ),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Image.asset(
                  'assets/images/album_1.png',
                  width: 140,
                  height: 140,
                  fit: BoxFit.cover,
                  errorBuilder: (
                      context,
                      error,
                      stackTrace,
                      ) {
                    return Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        borderRadius:
                        BorderRadius.circular(22),
                        color: Colors.white10,
                      ),
                      child: const Icon(
                        CupertinoIcons.music_note_2,
                        color: Colors.white54,
                        size: 45,
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(width: 18),

              const Expanded(
                child: Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      'NOW PLAYING',
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.8,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      'Afterglow',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    SizedBox(height: 6),

                    Text(
                      'A soft collection for late-night listening.',
                      style: TextStyle(
                        color: Colors.white60,
                        height: 1.3,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // BOTTOM NAVIGATION
  // ---------------------------------------------------------------------------

  Widget _navBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        16,
        0,
        16,
        12,
      ),
      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.center,
        children: [
          // Main navigation pill
          Expanded(
            child: LiquidGlass(
              radius: 36,
              opacity: 0.20,
              child: Container(
                height: 68,
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  borderRadius:
                  BorderRadius.circular(36),
                  border: Border.all(
                    color: Colors.white.withValues(
                      alpha: 0.22,
                    ),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _BottomNavButton(
                        icon:
                        CupertinoIcons.house_fill,
                        selected: tab == 0,
                        onPressed: () {
                          setState(() {
                            tab = 0;
                          });
                        },
                      ),
                    ),

                    Expanded(
                      child: _BottomNavButton(
                        icon:
                        CupertinoIcons.heart_fill,
                        selected: tab == 1,
                        onPressed: () {
                          setState(() {
                            tab = 1;
                          });
                        },
                      ),
                    ),

                    Expanded(
                      child: _BottomNavButton(
                        icon:
                        CupertinoIcons.music_albums,
                        selected: tab == 2,
                        onPressed: () {
                          setState(() {
                            tab = 2;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(width: 12),

          // Search button
          _GlassCircleButton(
            icon: showSearch
                ? CupertinoIcons.xmark
                : CupertinoIcons.search,
            size: 68,
            onPressed: () {
              setState(() {
                // Search belongs to the Library.
                if (tab != 0) {
                  tab = 0;
                  showSearch = true;
                } else {
                  showSearch = !showSearch;
                }
              });
            },
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// LIQUID GLASS CIRCLE BUTTON
// =============================================================================

class _GlassCircleButton extends StatelessWidget {
  const _GlassCircleButton({
    required this.icon,
    required this.onPressed,
    this.size = 48,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: LiquidGlass(
        radius: size / 2,
        opacity: 0.18,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white.withValues(
                alpha: 0.35,
              ),
              width: 1,
            ),
          ),
          child: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: onPressed,
            child: Icon(
              icon,
              color: Colors.white,
              size: size * 0.48,
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// BOTTOM NAVIGATION BUTTON
// =============================================================================

class _BottomNavButton extends StatelessWidget {
  const _BottomNavButton({
    required this.icon,
    required this.selected,
    required this.onPressed,
  });

  final IconData icon;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(
          milliseconds: 220,
        ),
        curve: Curves.easeOut,
        height: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          color: selected
              ? Colors.white.withValues(
            alpha: 0.10,
          )
              : Colors.transparent,
        ),
        child: Center(
          child: AnimatedScale(
            scale: selected ? 1.08 : 1.0,
            duration: const Duration(
              milliseconds: 180,
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: selected ? 30 : 27,
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// BACKGROUND
// =============================================================================

class _Background extends StatelessWidget {
  const _Background();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: [
          Positioned(
            top: -100,
            left: -80,
            child: _orb(
              const Color(0xFF7C4DFF),
              260,
            ),
          ),

          Positioned(
            top: 300,
            right: -110,
            child: _orb(
              const Color(0xFFE950B7),
              300,
            ),
          ),

          Positioned(
            bottom: -150,
            left: 100,
            child: _orb(
              const Color(0xFF3158FF),
              280,
            ),
          ),
        ],
      ),
    );
  }

  Widget _orb(
      Color color,
      double size,
      ) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withValues(
          alpha: 0.18,
        ),
        boxShadow: [
          BoxShadow(
            color: color.withValues(
              alpha: 0.16,
            ),
            blurRadius: 90,
            spreadRadius: 30,
          ),
        ],
      ),
    );
  }
}