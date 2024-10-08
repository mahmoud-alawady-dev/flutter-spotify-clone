import 'dart:io';
import 'dart:ui';
import 'package:music_app/core/providers/current_user_notifier.dart';
import 'package:music_app/core/utils.dart';
import 'package:music_app/features/home/repositories/home_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'home_viewmodel.g.dart';

@riverpod
class HomeViewmodel extends _$HomeViewmodel {
  late HomeRepo _homeRepo;

  @override
  AsyncValue<String?> build() {
    _homeRepo = ref.watch(homeRepoProvider);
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
}
