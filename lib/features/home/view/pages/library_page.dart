import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_app/core/providers/current_song_notifier.dart';
import 'package:music_app/core/theme/app_pallete.dart';
import 'package:music_app/core/widgets/loader.dart';
import 'package:music_app/features/home/view/pages/upload_song_page.dart';
import 'package:music_app/features/home/viewmodel/home_viewmodel.dart';

class LibraryPage extends ConsumerWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(getFavSongsProvider).when(
          data: (data) {
            return ListView.builder(
              padding: EdgeInsets.only(top: 80),
              itemCount: data.length + 1,
              itemBuilder: (context, index) {
                if (index == data.length) {
                  return ListTile(
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const UploadSongPage(),
                      ),
                    ),
                    leading: const CircleAvatar(
                      backgroundColor: Pallete.backgroundColor,
                      radius: 35,
                      child: Icon(CupertinoIcons.plus),
                    ),
                    title: const Text(
                      'Upload New Song',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  );
                }
                final song = data[index];
                return ListTile(
                  onTap: () {
                    ref
                        .read(currentSongNotifierProvider.notifier)
                        .updateSong(song, data);
                  },
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(song.thumbnailUrl),
                    backgroundColor: Pallete.backgroundColor,
                    radius: 35,
                  ),
                  title: Text(
                    song.songName,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(
                    song.artist,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              },
            );
          },
          error: (error, st) => Center(child: Text(error.toString())),
          loading: () => Loader(),
        );
  }
}
