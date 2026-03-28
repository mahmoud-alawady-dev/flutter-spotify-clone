import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_app/core/providers/current_song_notifier.dart';
import 'package:music_app/core/theme/app_pallete.dart';
import 'package:music_app/core/utils.dart';
import 'package:music_app/core/widgets/loader.dart';
import 'package:music_app/features/home/view/widgets/song_card_widget.dart';
import 'package:music_app/features/home/viewmodel/home_viewmodel.dart';

class SongsPage extends ConsumerWidget {
  const SongsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recentlyPlayedSongs =
        ref.watch(homeViewmodelProvider.notifier).getRecentlyPlayedSongs();
    final currentSong = ref.watch(currentSongNotifierProvider);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      decoration: currentSong == null
          ? null
          : BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  hexToColor(currentSong.hexCode),
                  Pallete.transparentColor,
                ],
                stops: const [0.0, 0.3],
              ),
            ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 64),
            _buildLabel('Recently Played'),
            GridView.builder(
              padding: const EdgeInsets.all(12),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 200,
                childAspectRatio: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: recentlyPlayedSongs.length > 6
                  ? 6
                  : recentlyPlayedSongs.length,
              itemBuilder: (_, index) {
                final song = recentlyPlayedSongs[index];
                return GestureDetector(
                  onTap: () {
                    ref
                        .read(currentSongNotifierProvider.notifier)
                        .updateSong(song, recentlyPlayedSongs);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Pallete.borderColor,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    padding: const EdgeInsets.only(right: 20),
                    child: Row(
                      children: [
                        Container(
                          width: 56,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage(
                                song.thumbnailUrl,
                              ),
                              fit: BoxFit.cover,
                            ),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(6),
                              bottomLeft: Radius.circular(6),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            song.songName,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              overflow: TextOverflow.ellipsis,
                            ),
                            maxLines: 1,
                          ),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 40),
            _buildLabel('Latest today'),
            SizedBox(
              height: 260,
              child: ref.watch(getAllSongsProvider).when(
                    data: (songs) {
                      return ListView.builder(
                        padding: const EdgeInsets.all(12),
                        scrollDirection: Axis.horizontal,
                        itemCount: songs.length,
                        itemBuilder: (_, index) {
                          return SongCardWidget(
                              song: songs[index],
                              onTap: () {
                                ref
                                    .read(currentSongNotifierProvider.notifier)
                                    .updateSong(songs[index], songs);
                              });
                        },
                      );
                    },
                    error: (error, st) {
                      return Center(
                        child: Text(
                          error.toString(),
                        ),
                      );
                    },
                    loading: () => const Loader(),
                  ),
            ),
            const SizedBox(height: 120),
          ],
        ),
      ),
    );
  }

  _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 23,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
