import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../app_state.dart';
import 'liquid_glass.dart';

class MiniPlayer extends StatelessWidget {
  const MiniPlayer({super.key, required this.state, required this.onOpen});

  final AppState state;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final song = state.currentSong;
    if (song == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
      child: LiquidGlass(
        radius: 24,
        opacity: 0.24,
        child: CupertinoButton(
          padding: const EdgeInsets.all(8),
          onPressed: onOpen,
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(song.artwork, width: 50, height: 50, fit: BoxFit.cover),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(song.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                    Text(song.artist, style: const TextStyle(color: Colors.white60, fontSize: 12)),
                  ],
                ),
              ),
              CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: state.togglePlayPause,
                child: Icon(
                  state.isPlaying ? CupertinoIcons.pause_fill : CupertinoIcons.play_fill,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: state.next,
                child: const Icon(CupertinoIcons.forward_fill, color: Colors.white, size: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
