import 'ApiService.dart';
import '../models/Compte.dart';
import '../messages/ErrorMessages.dart';
import '../models/ApiResponse.dart';
import '../exceptions/exceptions.dart';
import 'AuthService.dart';



class CompteService {
  final ApiService _api = ApiService();
  final AuthService _authService = AuthService();

  Future<Compte> getSolde(String phoneNumber) async {
    final token = _authService.getAccessToken();
    if (token == null) {
      throw AuthException('Token d\'accès manquant');
    }

    final response = await _api.get<Compte>('/compte/solde', (data) => Compte.fromJson(data), token: token, queryParams: {'phone': phoneNumber});

    if (response.success && response.data != null) {
      return response.data!;
    } else {
      throw ApiException(response.message ?? 'Échec de récupération du solde');
    }
  }
}