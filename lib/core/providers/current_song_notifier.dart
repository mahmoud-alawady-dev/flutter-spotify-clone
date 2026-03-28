import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:music_app/features/home/models/song_model.dart';
import 'package:music_app/features/home/repositories/home_local_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'current_song_notifier.g.dart';

@riverpod
class CurrentSongNotifier extends _$CurrentSongNotifier {
  AudioPlayer? _audioPlayer;
  late HomeLocalRepo _homeLocalRepo;

  @override
  SongStateModel? build() {
    _homeLocalRepo = ref.watch(homeLocalRepoProvider);
    return null;
  }

  void updateSong(SongModel song) async {
    await _audioPlayer?.dispose();

    _audioPlayer = AudioPlayer();
    final source = AudioSource.uri(
      Uri.parse(song.songUrl),
      tag: MediaItem(
        id: song.id,
        title: song.songName,
        artist: song.artist,
        artUri: Uri.parse(song.thumbnailUrl),
      ),
    );
    await _audioPlayer!.setAudioSource(source);

    _audioPlayer!.playerStateStream.listen(
      (event) {
        if (event.processingState == ProcessingState.completed) {
          _audioPlayer!.seek(Duration(seconds: 0));
          _audioPlayer!.pause();
        }
        if (event.playing) {
          state = state!.copyWithNewPlayState(true);
        } else {
          state = state!.copyWithNewPlayState(false);
        }
      },
    );

    _homeLocalRepo.writeSong(song);
    _audioPlayer!.play();

    state = SongStateModel(song, isPlaying: true);
  }

  void playPause() {
    if (state?.isPlaying == true) {
      _audioPlayer?.pause();
    } else {
      _audioPlayer?.play();
    }
    final oldPlayState = state?.isPlaying == true;
    state = state?.copyWithNewPlayState(!oldPlayState);
  }

  Stream<double>? getPositionPercentageStream() {
    if (_audioPlayer != null) {
      return _audioPlayer!.positionStream.map(
        (position) {
          final duration = _audioPlayer!.duration;
          if (duration == null) return 0;
          return position.inMilliseconds / duration.inMilliseconds;
        },
      );
    } else {
      return null;
    }
  }

  Stream<Duration> getPositionStream() {
    return _audioPlayer!.positionStream;
  }

  Stream<Duration?> getDurationStream() {
    return _audioPlayer!.durationStream;
  }

  void seek(double val) {
    _audioPlayer!.seek(
      Duration(
        milliseconds: (val * _audioPlayer!.duration!.inMilliseconds).round(),
      ),
    );
  }
}
