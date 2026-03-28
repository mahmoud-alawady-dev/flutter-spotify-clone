import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_app/core/providers/current_song_notifier.dart';
import 'package:music_app/core/providers/current_user_notifier.dart';
import 'package:music_app/core/theme/app_pallete.dart';
import 'package:music_app/core/utils.dart';
import 'package:music_app/features/home/viewmodel/home_viewmodel.dart';

class MusicPlayer extends ConsumerWidget {
  const MusicPlayer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentSong = ref.watch(currentSongNotifierProvider);
    final currentSongNotifier = ref.watch(currentSongNotifierProvider.notifier);

    final userFavs = ref.watch(
      currentUserNotifierProvider.select((user) => user?.favSongs),
    );

    double position = 0;
    bool isDragging = false;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            hexToColor(currentSong!.hexCode),
            const Color(0xff121212),
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Pallete.transparentColor,
        appBar: AppBar(
          backgroundColor: Pallete.transparentColor,
          leadingWidth: 56,
          leading: IconButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              icon: Icon(
                CupertinoIcons.chevron_down,
              )),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Expanded(
                flex: 5,
                // img
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 16),
                  child: Hero(
                    tag: 'song-image',
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: NetworkImage(currentSong.thumbnailUrl),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 4,
                child: Column(
                  children: [
                    // name and fav
                    Expanded(
                      flex: 2,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        textDirection: TextDirection.rtl,
                        children: [
                          // name
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                currentSong.songName,
                                style: const TextStyle(
                                    color: Pallete.whiteColor,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700),
                              ),
                              Text(
                                currentSong.artist,
                                style: const TextStyle(
                                    color: Pallete.subtitleText,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                          const Expanded(child: SizedBox()),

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
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // slider
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        overlayShape: SliderComponentShape.noOverlay,
                        trackHeight: 3,
                        thumbColor: Pallete.whiteColor,
                        activeTrackColor: Pallete.whiteColor,
                        inactiveTrackColor:
                            Pallete.whiteColor.withOpacity(0.117),
                      ),
                      child: StreamBuilder(
                        stream:
                            currentSongNotifier.getPositionPercentageStream(),
                        builder: (context, snapshot) {
                          if (snapshot.hasData) {
                            if (!isDragging) {
                              position = snapshot.data!;
                            }
                            return StatefulBuilder(
                                builder: (context, setState) {
                              return Slider(
                                  value: position,
                                  onChanged: (val) {
                                    setState(() {
                                      isDragging = true;
                                      position = val;
                                    });
                                  },
                                  onChangeEnd: (val) {
                                    isDragging = false;
                                    currentSongNotifier.seek(val);
                                  });
                            });
                          }
                          return const SizedBox();
                        },
                      ),
                    ),

                    // duration text
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        StreamBuilder(
                          stream: currentSongNotifier.getPositionStream(),
                          builder: (context, snapshot) {
                            if (snapshot.hasData) {
                              final position = snapshot.data!;
                              return Text(
                                formatDuration(position),
                                style: TextStyle(
                                  color: Pallete.subtitleText,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                ),
                              );
                            }
                            return const SizedBox();
                          },
                        ),
                        StreamBuilder(
                          stream: currentSongNotifier.getDurationStream(),
                          builder: (context, snapshot) {
                            if (snapshot.hasData) {
                              final duration = snapshot.data!;
                              return Text(
                                formatDuration(duration),
                                style: TextStyle(
                                  color: Pallete.subtitleText,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                ),
                              );
                            }
                            return const SizedBox();
                          },
                        ),
                      ],
                    ),

                    // control buttons
                    Expanded(
                      flex: 3,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // shuffle
                          // Padding(
                          //   padding: const EdgeInsets.all(10),
                          //   child: Image.asset(
                          //     'assets/images/shuffle.png',
                          //     color: Pallete.whiteColor,
                          //     width: 18,
                          //     height: 18,
                          //   ),
                          // ),

                          // prev
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: IconButton(
                              onPressed: currentSongNotifier.previousSong,
                              icon: Image.asset(
                                'assets/images/previous-song.png',
                                color: Pallete.whiteColor,
                                width: 18,
                                height: 18,
                              ),
                            ),
                          ),

                          // play
                          Padding(
                            padding: const EdgeInsets.all(4),
                            child: IconButton(
                              onPressed: currentSongNotifier.playPause,
                              icon: Icon(
                                currentSong.isPlaying
                                    ? CupertinoIcons.pause_circle_fill
                                    : CupertinoIcons.play_circle_fill,
                              ),
                              iconSize: 68,
                              color: Pallete.whiteColor,
                            ),
                          ),

                          // next
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: IconButton(
                              onPressed: currentSongNotifier.nextSong,
                              icon: Image.asset(
                                'assets/images/next-song.png',
                                color: Pallete.whiteColor,
                                width: 18,
                                height: 18,
                              ),
                            ),
                          ),

                          // repeat
                          // Padding(
                          //   padding: const EdgeInsets.all(10),
                          //   child: Image.asset(
                          //     'assets/images/repeat.png',
                          //     color: Pallete.whiteColor,
                          //     width: 18,
                          //     height: 18,
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                    // const SizedBox(height: 25),

                    // playlist and devices
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     Padding(
                    //       padding: const EdgeInsets.all(10),
                    //       child: Image.asset(
                    //         'assets/images/connect-device.png',
                    //         color: Pallete.whiteColor,
                    //       ),
                    //     ),
                    //     Padding(
                    //       padding: const EdgeInsets.all(10),
                    //       child: Image.asset(
                    //         'assets/images/playlist.png',
                    //         color: Pallete.whiteColor,
                    //       ),
                    //     ),
                    //   ],
                    // ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
