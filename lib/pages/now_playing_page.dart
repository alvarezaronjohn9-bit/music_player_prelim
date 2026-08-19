import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

import '../app_state.dart';
import '../widgets/liquid_glass.dart';

class NowPlayingPage extends StatelessWidget {
  const NowPlayingPage({super.key, required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    final song = state.currentSong;
    if (song == null) return const SizedBox.shrink();

    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: const Color(0xFF0B0717),
          body: Stack(
            children: [
              const _PlayingBackground(),
              SafeArea(
                child: Column(
                  children: [
                    Row(
                      children: [
                        CupertinoButton(
                          padding: const EdgeInsets.all(18),
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Icon(CupertinoIcons.chevron_down, color: Colors.white),
                        ),
                        const Expanded(child: Text('NOW PLAYING', textAlign: TextAlign.center, style: TextStyle(color: Colors.white54, fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: 2))),
                        CupertinoButton(
                          padding: const EdgeInsets.all(18),
                          onPressed: () => state.toggleFavorite(song),
                          child: Icon(state.isFavorite(song) ? CupertinoIcons.heart_fill : CupertinoIcons.heart, color: Colors.white),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Hero(
                      tag: 'artwork_${song.id}',
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(36),
                        child: Image.asset(song.artwork, width: 300, height: 300, fit: BoxFit.cover),
                      ),
                    ),
                    const SizedBox(height: 32),
                    Text(song.title, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 8),
                    Text(song.artist, style: const TextStyle(color: Colors.white60, fontSize: 16)),
                    const SizedBox(height: 26),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 26),
                      child: _Progress(state: state),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        CupertinoButton(
                          onPressed: state.toggleShuffle,
                          child: Icon(CupertinoIcons.shuffle, color: state.shuffle ? Colors.white : Colors.white54),
                        ),
                        CupertinoButton(
                          onPressed: state.previous,
                          child: const Icon(CupertinoIcons.backward_fill, color: Colors.white, size: 28),
                        ),
                        LiquidGlass(
                          radius: 36,
                          child: SizedBox(
                            width: 72,
                            height: 72,
                            child: CupertinoButton(
                              padding: EdgeInsets.zero,
                              onPressed: state.togglePlayPause,
                              child: Icon(
                                state.isPlaying ? CupertinoIcons.pause_fill : CupertinoIcons.play_fill,
                                color: CupertinoColors.white,
                                size: 30,
                              ),
                            ),
                          ),
                        ),
                        CupertinoButton(
                          onPressed: state.next,
                          child: const Icon(CupertinoIcons.forward_fill, color: Colors.white, size: 28),
                        ),
                        CupertinoButton(
                          onPressed: state.cycleRepeat,
                          child: Icon(
                            state.loopMode == LoopMode.one ? CupertinoIcons.repeat_1 : CupertinoIcons.repeat,
                            color: state.loopMode == LoopMode.off ? Colors.white54 : Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
                      child: LiquidGlass(
                        radius: 20,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              const Icon(CupertinoIcons.music_note_2, color: Colors.white70),
                              const SizedBox(width: 12),
                              Expanded(child: Text(song.album, style: const TextStyle(color: Colors.white70))),
                              Text(_repeatLabel(state.loopMode), style: const TextStyle(color: Colors.white54, fontSize: 12)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _repeatLabel(LoopMode mode) {
    switch (mode) {
      case LoopMode.off:
        return 'Repeat off';
      case LoopMode.all:
        return 'Repeat all';
      case LoopMode.one:
        return 'Repeat one';
    }
  }
}

class _Progress extends StatelessWidget {
  const _Progress({required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    final max = state.duration.inMilliseconds.toDouble();
    final value = state.position.inMilliseconds.clamp(0, max > 0 ? max : 1).toDouble();
    return Column(
      children: [
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 4,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
            activeTrackColor: Colors.white,
            inactiveTrackColor: Colors.white24,
            thumbColor: Colors.white,
          ),
          child: Slider(value: value, min: 0, max: max > 0 ? max : 1, onChanged: max > 0 ? state.seek : null),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(_format(state.position), style: const TextStyle(color: Colors.white54, fontSize: 12)),
            Text(_format(state.duration), style: const TextStyle(color: Colors.white54, fontSize: 12)),
          ],
        ),
      ],
    );
  }

  String _format(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}

class _PlayingBackground extends StatelessWidget {
  const _PlayingBackground();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(child: Container(decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF24144C), Color(0xFF0B0717), Color(0xFF170C2D)])))),
        Positioned(top: -80, left: -40, child: _orb(const Color(0xFFB15CFF), 280)),
        Positioned(bottom: -100, right: -50, child: _orb(const Color(0xFFFF4EAA), 320)),
      ],
    );
  }

  Widget _orb(Color color, double size) => Container(width: size, height: size, decoration: BoxDecoration(shape: BoxShape.circle, color: color.withValues(alpha: 0.16), boxShadow: [BoxShadow(color: color.withValues(alpha: 0.20), blurRadius: 100, spreadRadius: 20)]));
}
