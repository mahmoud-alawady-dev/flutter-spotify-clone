import 'dart:io';
import 'dart:ui';
import 'package:fpdart/fpdart.dart';
import 'package:music_app/core/providers/current_user_notifier.dart';
import 'package:music_app/core/utils.dart';
import 'package:music_app/features/home/models/song_model.dart';
import 'package:music_app/features/home/repositories/home_local_repo.dart';
import 'package:music_app/features/home/repositories/home_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'home_viewmodel.g.dart';

@riverpod
Future<List<SongModel>> getAllSongs(GetAllSongsRef ref) async {
  final token =
      ref.watch(currentUserNotifierProvider.select((user) => user?.token));
  final res = await ref.watch(homeRepoProvider).getAllSongs(token: token!);
  return switch (res) {
    Left(value: final l) => throw l.msg,
    Right(value: final r) => r,
  };
}

@riverpod
Future<List<SongModel>> getFavSongs(GetFavSongsRef ref) async {
  final token =
      ref.watch(currentUserNotifierProvider.select((user) => user?.token));
  final res = await ref.watch(homeRepoProvider).getFavSongs(token: token!);
  return switch (res) {
    Left(value: final l) => throw l.msg,
    Right(value: final r) => r,
  };
}

@riverpod
class HomeViewmodel extends _$HomeViewmodel {
  late HomeRepo _homeRepo;
  late HomeLocalRepo _homeLocalRepo;

  @override
  AsyncValue<String?> build() {
    _homeRepo = ref.watch(homeRepoProvider);
    _homeLocalRepo = ref.watch(homeLocalRepoProvider);
    return AsyncValue.data(null);
  }

  Future<void> uploadSong({
    required File selectedAudio,
    required File selectedImage,
    required String songName,
    required String artist,
    required Color color,
  }) async {
    state = AsyncValue.loading();
    final token = ref.read(currentUserNotifierProvider)!.token!;
    final res = await _homeRepo.uploadSong(
        songPath: selectedAudio.path,
        songName: songName,
        thumbnailPath: selectedImage.path,
        artist: artist,
        hexCode: colorToHex(color),
        token: token);

    res.fold(
      (l) => state = AsyncValue.error(l.msg, StackTrace.current),
      (r) => state = AsyncValue.data(r),
    );

    return;
  }

  List<SongModel> getRecentlyPlayedSongs() {
    return _homeLocalRepo.readSongs();
  }

  Future<void> favSong({
    required String songId,
  }) async {
    state = AsyncValue.loading();
    final token = ref.read(currentUserNotifierProvider)!.token!;
    final res = await _homeRepo.favSong(token: token, songId: songId);

    res.fold(
      (l) => state = AsyncValue.error(l.msg, StackTrace.current),
      (r) {
        final oldUser = ref.read(currentUserNotifierProvider)!;

        if (r) {
          ref
              .read(currentUserNotifierProvider.notifier)
              .addUser(oldUser.addFavSong(songId));
        } else {
          ref
              .read(currentUserNotifierProvider.notifier)
              .addUser(oldUser.removeFavSong(songId));
        }
        ref.invalidate(getFavSongsProvider);
        state = AsyncValue.data(
            r ? 'added to favourites' : 'removed from favourites');
      },
    );
  }
}
