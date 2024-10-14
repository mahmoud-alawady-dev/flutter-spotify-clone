class SongModel {
  final String songUrl;
  final String id;
  final String songName;
  final String hexCode;
  final String thumbnailUrl;
  final String artist;

  const SongModel({
    required this.songUrl,
    required this.id,
    required this.songName,
    required this.hexCode,
    required this.thumbnailUrl,
    required this.artist,
  });

  factory SongModel.fromMap(Map<String, dynamic> map) {
    return SongModel(
        songUrl: map['song_url'],
        id: map['id'],
        songName: map['song_name'],
        hexCode: map['hex_code'],
        thumbnailUrl: map['thumbnail_url'],
        artist: map['artist']);
  }

  Map<String, dynamic> toMap() {
    return {
      'song_url': songUrl,
      'id': id,
      'song_name': songName,
      'hex_code': hexCode,
      'thumbnail_url': thumbnailUrl,
      'artist': artist,
    };
  }
}

class SongStateModel extends SongModel {
  final bool isPlaying;

  SongStateModel(SongModel song, {required this.isPlaying})
      : super(
            songUrl: song.songUrl,
            id: song.id,
            songName: song.songName,
            hexCode: song.hexCode,
            thumbnailUrl: song.thumbnailUrl,
            artist: song.artist);

  SongStateModel copyWithNewPlayState(bool newState) {
    return SongStateModel(
      SongModel(
        songUrl: songUrl,
        id: id,
        songName: songName,
        hexCode: hexCode,
        thumbnailUrl: thumbnailUrl,
        artist: artist,
      ),
      isPlaying: newState,
    );
  }
}
