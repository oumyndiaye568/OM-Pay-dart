import 'package:dotenv/dotenv.dart';

class Env {
  static DotEnv _dotenv = DotEnv();

  static String get baseUrl {
    _dotenv.load();
    return _dotenv['BASE_URL'] ?? 'http://127.0.0.1:8000/api';
  }
}