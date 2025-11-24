
import 'ApiService.dart';
import '../messages/ErrorMessages.dart';
import '../messages/SuccessMessage.dart';
import '../models/ApiResponse.dart';
import '../models/OtpResponse.dart';
import '../models/TokenResponse.dart';
import '../exceptions/exceptions.dart';

class UserService {
  final ApiService _api = ApiService();
    String? _accessToken; // stocke le token pour les requêtes futures
    String? _refreshToken;

  /// Envoyer OTP à un numéro existant
  Future<String> sendOtp(String phoneNumber) async
  {
    final body = {"phone_number": phoneNumber};

    final response = await _api.post<OtpResponse>('/send-otp', body, (data) => OtpResponse.fromJson(data));

    if (response.success && response.data != null) {
      return response.data!.otp;
    } else {
      throw ApiException(response.message ?? 'Échec d\'envoi OTP');
    }
  }


  /// Vérifier OTP et stocker les tokens
  Future<void> verifyOtp(String otp) async
  {
    final body = {"otp": otp};
    final response = await _api.post<TokenResponse>('/verify-otp', body, (data) => TokenResponse.fromJson(data));

    if (response.success && response.data != null) {
      _accessToken = response.data!.accessToken;
      _refreshToken = response.data!.refreshToken;
    } else {
      throw ValidationException(response.message ?? 'OTP invalide');
    }
  }

  // Getter pour récupérer les tokens
  String? get accessToken => _accessToken;
  String? get refreshToken => _refreshToken;





}


