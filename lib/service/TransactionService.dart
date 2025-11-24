import 'ApiService.dart';
import '../messages/ErrorMessages.dart';
import '../models/ApiResponse.dart';
import '../models/TransactionResult.dart';
import '../exceptions/exceptions.dart';
import 'AuthService.dart';

class TransactionService {
  final ApiService _api = ApiService();
  final AuthService _authService = AuthService();

  Future<ApiResponse<TransactionResult>> transferByPhone(String recipientPhone,   String amount, String devise) async {
    final token = _authService.getAccessToken();
    if (token == null) {
      throw AuthException('Token d\'accès manquant');
    }

    final body = {
      'recipient_phone': recipientPhone,
      'amount': amount,
      'divise': devise,
    };

    final response = await _api.post<TransactionResult>('/api/transactions/transfer/phone', body, (data) => TransactionResult.fromJson(data), token: token);

    return response;
  }
}