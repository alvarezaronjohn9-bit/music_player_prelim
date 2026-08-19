import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../models/song.dart';
import '../widgets/liquid_glass.dart';

class SongTile extends StatelessWidget {
  const SongTile({
    super.key,
    required this.song,
    required this.selected,
    required this.favorite,
    required this.onTap,
    required this.onFavorite,
    required this.onAdd,
  });

  final Song song;
  final bool selected;
  final bool favorite;
  final VoidCallback onTap;
  final VoidCallback onFavorite;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: LiquidGlass(
        radius: 20,
        opacity: selected ? 0.24 : 0.11,
        child: CupertinoButton(
          padding: const EdgeInsets.all(10),
          onPressed: onTap,
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.asset(
                  song.artwork,
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      song.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${song.artist} • ${song.album}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.60),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: onFavorite,
                child: Icon(
                  favorite ? CupertinoIcons.heart_fill : CupertinoIcons.heart,
                  color: favorite ? const Color(0xFFFF79B0) : Colors.white70,
                  size: 21,
                ),
              ),
              CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: onAdd,
                child: const Icon(
                  CupertinoIcons.add_circled,
                  color: Colors.white70,
                  size: 21,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
