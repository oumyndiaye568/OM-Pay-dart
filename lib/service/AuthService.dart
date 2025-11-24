import '../exceptions/exceptions.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();

  factory AuthService() => _instance;

  AuthService._internal();

  String? _accessToken;
  String? _refreshToken;

  void setTokens(String accessToken, String refreshToken) {
    _accessToken = accessToken;
    _refreshToken = refreshToken;
  }

  String? getAccessToken() {
    return _accessToken;
  }

  String? getRefreshToken() => _refreshToken;

  void clearTokens() {
    _accessToken = null;
    _refreshToken = null;
  }

  bool isAuthenticated() => _accessToken != null;
}