import 'User.dart';
import 'Compte.dart';


class AuthMeResponse {
  final User user;
  final Compte compte;
  final List<Transaction> transactions;

  AuthMeResponse({
    required this.user,
    required this.compte,
    required this.transactions,
  });

  factory AuthMeResponse.fromJson(Map<String, dynamic> json) {
    return AuthMeResponse(
      user: User.fromJson(json['user']),
      compte: Compte.fromJson(json['compte']),
      transactions: (json['transactions'] as List?)
          ?.map((tx) => Transaction.fromJson(tx))
          .toList() ?? [],
    );
  }
}
