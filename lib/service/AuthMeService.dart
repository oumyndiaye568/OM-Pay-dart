import '../models/AuthMeResponse.dart';
import 'ApiService.dart';
import '../messages/ErrorMessages.dart';
import '../models/ApiResponse.dart';
import '../exceptions/exceptions.dart';
import 'AuthService.dart';

class AuthMeService {

  final ApiService _api = ApiService();
  final AuthService _authService = AuthService();
  Future<AuthMeResponse> getAuthMe() async {
    final token = _authService.getAccessToken();
    if (token == null) {
      throw AuthException('Token d\'accès manquant');
    }

    final response = await _api.get<AuthMeResponse>('/auth/me', (data) => AuthMeResponse.fromJson(data), token: token);

    if (response.success && response.data != null) {
      return response.data!;
    } else {
      throw ApiException(response.message ?? 'Échec de récupération des données');
    }
  }




  }