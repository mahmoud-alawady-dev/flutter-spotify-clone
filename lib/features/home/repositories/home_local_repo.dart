import 'package:hive/hive.dart';
import 'package:music_app/core/constants/hive_const.dart';
import 'package:music_app/features/home/models/song_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_local_repo.g.dart';

@riverpod
HomeLocalRepo homeLocalRepo(HomeLocalRepoRef ref) {
  return HomeLocalRepo();
}

class HomeLocalRepo {
  final Box box = Hive.box(recentlyPlayedBox);

  void writeSong(SongModel song) {
    box.put(song.id, song.toMap());
  }

  List<SongModel> readSongs() {
    List<SongModel> songs = [];
    for (var key in box.keys) {
      songs.add(SongModel.fromMap(box.get(key)));
    }
    return songs;
  }
}
