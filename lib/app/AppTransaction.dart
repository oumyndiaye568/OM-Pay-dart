import '../service/TransactionService.dart';
import '../models/ApiResponse.dart';
import '../models/TransactionResult.dart';

class AppTransaction {
  final TransactionService transactionService;

  AppTransaction(this.transactionService);

  Future<ApiResponse<TransactionResult>> transferByPhone(String recipientPhone, String amount, String currency) async {
    return await transactionService.transferByPhone(recipientPhone, amount, currency);
  }
}
