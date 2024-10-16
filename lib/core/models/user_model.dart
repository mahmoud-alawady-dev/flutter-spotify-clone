import 'package:music_app/features/home/models/fav_song_model.dart';

class UserModel {
  final String id;
  final String name;
  final String email;
  final String? token;
  final List<FavSongModel> favSongs;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.favSongs,
    this.token,
  });

  factory UserModel.fromMap(
      {required Map<String, dynamic> user, String? token}) {
    List<FavSongModel> favSongs = [];
    for (var favSong in user['favourites'] ?? []) {
      favSongs.add(FavSongModel.fromMap(favSong));
    }
    return UserModel(
      id: user['id'] ?? '',
      name: user['name'] ?? '',
      email: user['email'] ?? '',
      favSongs: favSongs,
      token: token,
    );
  }

  UserModel addFavSong(String songId) {
    List<FavSongModel> newFavSongs = List.from(favSongs)
      ..add(
        FavSongModel(
          songId: songId,
          userId: 'no id',
          id: 'no id',
        ),
      );

    return UserModel(
      id: id,
      name: name,
      email: email,
      token: token,
      favSongs: newFavSongs,
    );
  }

  UserModel removeFavSong(String songId) {
    final newFavSongs =
        favSongs.where((song) => song.songId != songId).toList();

    return UserModel(
      id: id,
      name: name,
      email: email,
      token: token,
      favSongs: newFavSongs,
    );
  }

  @override
  String toString() {
    return 'UserModel($name::$email::$id::$token)';
  }
}
