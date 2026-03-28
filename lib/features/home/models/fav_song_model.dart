class FavSongModel {
  final String songId;
  final String userId;
  final String id;

  const FavSongModel({
    required this.songId,
    required this.userId,
    required this.id,
  });

  factory FavSongModel.fromMap(Map<String, dynamic> map) {
    return FavSongModel(
      songId: map['song_id'],
      userId: map['user_id'],
      id: map['id'],
    );
  }
}
