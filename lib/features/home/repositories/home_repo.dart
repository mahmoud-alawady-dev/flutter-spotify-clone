import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:http/http.dart' as http;
import 'package:music_app/core/constants/server_const.dart';
import 'package:music_app/core/failure/failure.dart';
import 'package:music_app/features/home/models/song_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_repo.g.dart';

@riverpod
HomeRepo homeRepo(HomeRepoRef ref) {
  return HomeRepo();
}

class HomeRepo {
  Future<Either<AppFailure, String>> uploadSong({
    required String songPath,
    required String songName,
    required String thumbnailPath,
    required String artist,
    required String hexCode,
    required String token,
  }) async {
    try {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('${ServerConst.serverURL}/song/upload'),
      );

      request
        ..files.addAll([
          await http.MultipartFile.fromPath('song', songPath),
          await http.MultipartFile.fromPath('thumbnail', thumbnailPath),
        ])
        ..fields.addAll({
          'artist': artist,
          'song_name': songName,
          'hex_code': hexCode,
        })
        ..headers.addAll({
          'x-auth-token': token,
        });
      debugPrint('sending request..');
      final res = await request.send();

      if (res.statusCode != 201) {
        debugPrint('request failed');
        return Left(AppFailure(await res.stream.bytesToString()));
      }
      debugPrint('request seccess');
      return Right(await res.stream.bytesToString());
    } catch (e) {
      return Left(AppFailure(e.toString()));
    }
  }

  Future<Either<AppFailure, List<SongModel>>> getAllSongs({
    required String token,
  }) async {
    try {
      final res = await http.get(
        Uri.parse('${ServerConst.serverURL}/song/list'),
        headers: {
          'Content-Type': 'application/json',
          'x-auth-token': token,
        },
      );
      var resBodyMap = jsonDecode(utf8.decode(res.bodyBytes));

      if (res.statusCode != 200) {
        resBodyMap = resBodyMap as Map<String, dynamic>;
        debugPrint(resBodyMap['detail']);
        return Left(AppFailure(resBodyMap['detail']));
      }
      resBodyMap = resBodyMap as List;
      List<SongModel> songs = [];
      for (final songMap in resBodyMap) {
        songs.add(SongModel.fromMap(songMap));
      }

      return Right(songs);
    } catch (e) {
      debugPrint(e.toString());
      return Left(AppFailure(e.toString()));
    }
  }

  Future<Either<AppFailure, bool>> favSong({
    required String token,
    required String songId,
  }) async {
    try {
      final res = await http.post(
        Uri.parse('${ServerConst.serverURL}/song/fav'),
        headers: {
          'Content-Type': 'application/json',
          'x-auth-token': token,
        },
        body: jsonEncode({'song_id': songId}),
      );
      var resBodyMap = jsonDecode(utf8.decode(res.bodyBytes));

      if (res.statusCode != 200) {
        resBodyMap = resBodyMap as Map<String, dynamic>;
        debugPrint(resBodyMap['detail']);
        return Left(AppFailure(resBodyMap['detail']));
      }

      return Right(resBodyMap['message']);
    } catch (e) {
      debugPrint(e.toString());
      return Left(AppFailure(e.toString()));
    }
  }

  Future<Either<AppFailure, List<SongModel>>> getFavSongs({
    required String token,
  }) async {
    try {
      final res = await http.get(
        Uri.parse('${ServerConst.serverURL}/song/list/favs'),
        headers: {
          'Content-Type': 'application/json',
          'x-auth-token': token,
        },
      );
      var resBodyMap = jsonDecode(utf8.decode(res.bodyBytes));

      if (res.statusCode != 200) {
        resBodyMap = resBodyMap as Map<String, dynamic>;
        debugPrint(resBodyMap['detail']);
        return Left(AppFailure(resBodyMap['detail']));
      }
      resBodyMap = resBodyMap as List;
      List<SongModel> songs = [];
      for (final songMap in resBodyMap) {
        songs.add(SongModel.fromMap(songMap['song']));
      }

      return Right(songs);
    } catch (e) {
      debugPrint(e.toString());
      return Left(AppFailure(e.toString()));
    }
  }
}
