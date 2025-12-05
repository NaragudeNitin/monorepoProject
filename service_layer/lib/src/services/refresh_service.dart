class RefreshService {
  Future<R> refresh<R>({
    required Future<R> Function() load,
    Duration delay = const Duration(milliseconds: 400),
    void Function()? before,
    void Function(R result)? after,
  }) async {
    before?.call();
    if (delay.inMilliseconds > 0) {
      await Future<void>.delayed(delay);
    }
    final R result = await load();
    after?.call(result);
    return result;
  }
}










