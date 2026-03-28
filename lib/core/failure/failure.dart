class AppFailure {
  final String msg;
  AppFailure([this.msg = 'Sorry, an unexpected error occurred!']);

  @override
  String toString() => msg;
}
