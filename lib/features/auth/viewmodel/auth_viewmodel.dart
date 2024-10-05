import 'package:music_app/core/providers/current_user_notifier.dart';
import 'package:music_app/features/auth/model/user_model.dart';
import 'package:music_app/features/auth/repositories/auth_local_repo.dart';
import 'package:music_app/features/auth/repositories/auth_remote_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_viewmodel.g.dart';

@riverpod
class AuthViewmodel extends _$AuthViewmodel {
  late AuthRemoteRepo _authRemoteRepo;
  late AuthLocalRepo _authLocalRepo;
  late CurrentUserNotifier _currentUserNotifier;

  @override
  AsyncValue<UserModel?> build() {
    _authRemoteRepo = ref.watch(authRemoteRepoProvider);
    _authLocalRepo = ref.watch(authLocalRepoProvider);
    _currentUserNotifier = ref.watch(currentUserNotifierProvider.notifier);
    return AsyncValue.data(null);
  }

  Future<void> initSharedPrefs() async {
    await _authLocalRepo.init();
  }

  Future<void> signUpUser(
      {required String name,
      required String email,
      required String password}) async {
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
      (r) {
        _authLocalRepo.setToken(r.token);
        _currentUserNotifier.addUser(r);
        state = AsyncValue.data(r);
      },
    );
  }

  Future<UserModel?> getUserData() async {
    state = AsyncValue.loading();
    final token = _authLocalRepo.getToken();
    if (token != null) {
      final user = await _authRemoteRepo.getUserData(token);
      user.fold(
        (l) => state = AsyncValue.error(l.msg, StackTrace.current),
        (r) {
          _currentUserNotifier.addUser(r);
          state = AsyncValue.data(r);
        },
      );
      return user.getRight().toNullable();
    } else {
      return null;
    }
  }
}
