import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:http/http.dart' as http;
import 'package:music_app/core/constants/server_const.dart';
import 'package:music_app/core/failure/failure.dart';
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
}
