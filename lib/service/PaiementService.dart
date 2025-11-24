import 'ApiService.dart';
import '../messages/ErrorMessages.dart';
import '../models/ApiResponse.dart';
import '../models/PaiementResult.dart';
import '../exceptions/exceptions.dart';
import 'AuthService.dart';

class PaiementService {
  final ApiService _api = ApiService();
  final AuthService _authService = AuthService();

  Future<ApiResponse<PaiementResult>> paiement(String numeroDestinataire, String codeMarchand, double amount) async {
    final token = _authService.getAccessToken();
    if (token == null) {
      throw AuthException('Token d\'accès manquant');
    }

    final body = {
      if (numeroDestinataire.isNotEmpty) 'recipient_phone': numeroDestinataire,
      if (codeMarchand.isNotEmpty) 'merchant_code': codeMarchand,
      'amount': amount,
    };

    final response = await _api.post<PaiementResult>('/compte/paiement', body, (data) => PaiementResult.fromJson(data), token: token);

    return response;
  }
}