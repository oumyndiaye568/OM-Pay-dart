import 'dart:io';
import '../app/AppTransaction.dart';
import '../models/ApiResponse.dart';
import '../models/TransactionResult.dart';
import '../exceptions/exceptions.dart';

class TransactionView {
  void displayTransactionResult(TransactionResult result) {
    print("Transaction réussie à ${result.recipientName} ${result.recipientSurname} (${result.recipientPhone})");
  }

  Future<void> handleTransaction(AppTransaction appTransaction) async {
    stdout.write("Numéro du destinataire : ");
    String? recipientPhone = stdin.readLineSync();
    if (recipientPhone != null && !recipientPhone.startsWith('+221')) {
      recipientPhone = '+221$recipientPhone';
    }
    stdout.write("Montant : ");
    final amountStr = stdin.readLineSync();
    final amount = double.tryParse(amountStr ?? '');
    if (recipientPhone != null && recipientPhone.isNotEmpty && amount != null && amount > 0) {
      try {
        final response = await appTransaction.transferByPhone(recipientPhone, amount.toString(), 'FCFA');
        if (response.success && response.data != null) {
          displayTransactionResult(response.data!);
        } else {
          print("Erreur : ${response.message ?? 'Transaction échouée'}");
        }
      } on AuthException catch (e) {
        print("Erreur d'authentification : ${e.message}");
      } on ApiException catch (e) {
        print("Erreur API : ${e.message}");
      } catch (e) {
        print("Erreur inattendue : $e");
      }
    } else {
      print("Entrée invalide.");
    }
  }
}