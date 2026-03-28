import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_app/core/providers/current_song_notifier.dart';
import 'package:music_app/core/providers/current_user_notifier.dart';
import 'package:music_app/core/theme/app_pallete.dart';
import 'package:music_app/core/utils.dart';
import 'package:music_app/features/home/view/widgets/music_player.dart';
import 'package:music_app/features/home/viewmodel/home_viewmodel.dart';

class MusicSlab extends ConsumerWidget {
  const MusicSlab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentSong = ref.watch(currentSongNotifierProvider);
    final songNotifier = ref.read(currentSongNotifierProvider.notifier);
    final userFavs = ref.watch(
      currentUserNotifierProvider.select((user) => user?.favSongs),
    );
    if (currentSong == null) {
      return const SizedBox.shrink();
    }

    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) {
            return const MusicPlayer();
          },
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final tween = Tween(begin: Offset(0, 1), end: Offset.zero).chain(
              CurveTween(curve: Curves.easeIn),
            );
            final offsetAnimation = animation.drive(tween);
            return SlideTransition(position: offsetAnimation, child: child);
          },
        ),
      ),
      child: Stack(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            height: 60,
            width: MediaQuery.of(context).size.width - 16,
            decoration: BoxDecoration(
              color: hexToColor(currentSong.hexCode),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  // img
                  Hero(
                    tag: 'song-image',
                    child: Container(
                      width: 48,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        image: DecorationImage(
                          image: NetworkImage(currentSong.thumbnailUrl),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),

                  // name
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          currentSong.songName,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          currentSong.artist,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Pallete.subtitleText,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),

                  // fav
                  IconButton(
                    onPressed: () {
                      ref
                          .read(homeViewmodelProvider.notifier)
                          .favSong(songId: currentSong.id);
                    },
                    icon: Icon(
                      (userFavs ?? [])
                              .map((song) => song.songId)
                              .contains(currentSong.id)
                          ? CupertinoIcons.heart_fill
                          : CupertinoIcons.heart,
                      color: Pallete.whiteColor,
                    ),
                  ),

                  // play
                  IconButton(
                      onPressed: songNotifier.playPause,
                      icon: Icon(
                        currentSong.isPlaying
                            ? CupertinoIcons.pause_fill
                            : CupertinoIcons.play_fill,
                        color: Pallete.whiteColor,
                      )),
                ],
              ),
            ),
          ),

          // bars
          _buildBar(
            MediaQuery.of(context).size.width - 32,
            Pallete.inactiveSeekColor,
          ),
          StreamBuilder(
            stream: songNotifier.getPositionPercentageStream(),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                final position = snapshot.data!;
                return _buildBar(
                  position * (MediaQuery.of(context).size.width - 32),
                  Pallete.whiteColor,
                );
              }
              return const SizedBox();
            },
          )
        ],
      ),
    );
  }

  Widget _buildBar(double width, Color color) {
    return Positioned(
      bottom: 0,
      left: 8,
      child: Container(
        width: width,
        height: 2,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(7),
        ),
      ),
    );
  }
}
