import 'network_exception.dart';

T guardNetwork<T>(T Function() body) {
  try {
    return body();
  } catch (e) {
    throw NetworkException(e.toString());
  }
}
