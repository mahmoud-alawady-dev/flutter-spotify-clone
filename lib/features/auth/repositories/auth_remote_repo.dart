import 'dart:convert';
import 'dart:io';
import 'package:fpdart/fpdart.dart';
import 'package:http/http.dart' as http;
import 'package:music_app/core/constants/server_const.dart';
import 'package:music_app/core/failure/failure.dart';
import 'package:music_app/core/models/user_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_remote_repo.g.dart';

@riverpod
AuthRemoteRepo authRemoteRepo(AuthRemoteRepoRef ref) {
  return AuthRemoteRepo();
}

class AuthRemoteRepo {
  Future<Either<AppFailure, UserModel>> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final res = await http.post(
        Uri.parse('${ServerConst.serverURL}/auth/signup'),
        headers: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
        }),
      );

      if (res.statusCode != 201) {
        final resBodyMap =
            jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
        return Left(AppFailure(resBodyMap['detail']));
      }

      return Right(
          UserModel.fromMap(user: jsonDecode(utf8.decode(res.bodyBytes))));
    } catch (e) {
      if (e is FormatException) {
        return Left(AppFailure('Invalid response from server: ${e.message}'));
      }
      return Left(AppFailure(e.toString()));
    }
  }

  Future<Either<AppFailure, UserModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      final res =
          await http.post(Uri.parse('${ServerConst.serverURL}/auth/login'),
              headers: {HttpHeaders.contentTypeHeader: 'application/json'},
              body: jsonEncode({
                'email': email,
                'password': password,
              }));

      if (res.statusCode != 200) {
        final resBodyMap =
            jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
        return Left(AppFailure(resBodyMap['detail']));
      }

      final resBodyMap =
          jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
      return Right(UserModel.fromMap(
          user: resBodyMap['user'], token: resBodyMap['token']));
    } catch (e) {
      if (e is FormatException) {
        return Left(AppFailure('Invalid response from server: ${e.message}'));
      }
      return Left(AppFailure(e.toString()));
    }
  }

  Future<Either<AppFailure, UserModel>> getUserData(String token) async {
    try {
      final res = await http.get(
        Uri.parse('${ServerConst.serverURL}/auth/'),
        headers: {
          HttpHeaders.contentTypeHeader: 'application/json',
          'x-auth-token': token
        },
      );

      if (res.statusCode != 200) {
        final resBodyMap =
            jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
        return Left(AppFailure(resBodyMap['detail']));
      }

      final resBodyMap =
          jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
      return Right(UserModel.fromMap(user: resBodyMap, token: token));
    } catch (e) {
      if (e is FormatException) {
        return Left(AppFailure('Invalid response from server: ${e.message}'));
      }
      return Left(AppFailure(e.toString()));
    }
  }
}
