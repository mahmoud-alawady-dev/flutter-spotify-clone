import 'package:music_app/features/auth/model/user_model.dart';
import 'package:music_app/features/auth/repositories/auth_remote_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_viewmodel.g.dart';

@riverpod
class AuthViewmodel extends _$AuthViewmodel {
  late AuthRemoteRepo _authRemoteRepo;
  @override
  AsyncValue<UserModel?> build() {
    _authRemoteRepo = ref.watch(authRemoteRepoProvider);
    return AsyncValue.data(null);
  }

  Future<void> signUpUser({
    required String name,
    required String email,
    required String password,
  }) async {
    state = AsyncValue.loading();

    final res = await _authRemoteRepo.signup(
      name: name,
      email: email,
      password: password,
    );
    res.fold(
      (l) => state = AsyncValue.error(l.msg, StackTrace.current),
      (r) => state = AsyncValue.data(r),
    );
  }

  Future<void> loginUser({
    required String email,
    required String password,
  }) async {
    state = AsyncValue.loading();

    final res = await _authRemoteRepo.login(
      email: email,
      password: password,
    );
    res.fold(
      (l) => state = AsyncValue.error(l.msg, StackTrace.current),
      (r) => state = AsyncValue.data(r),
    );
  }
}
