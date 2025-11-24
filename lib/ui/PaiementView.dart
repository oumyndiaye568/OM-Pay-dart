import 'dart:io';
import '../app/AppPaiement.dart';
import '../models/ApiResponse.dart';
import '../models/PaiementResult.dart';
import '../exceptions/exceptions.dart';

class PaiementView {
  void displayPaiementResult(PaiementResult result) {
    print("Paiement réussi !");
    if (result.merchantCode != null) {
      final merchantCode = result.merchantCode ?? 'N/A';
      final merchantName = result.merchantName ?? 'N/A';
      print("Code marchand : $merchantCode");
      print("Nom marchand : $merchantName");
    } else {
      final recipientPhone = result.recipientPhone ?? 'N/A';
      final recipientName = result.recipientName ?? 'N/A';
      print("Numéro destinataire : $recipientPhone");
      print("Nom destinataire : $recipientName");
    }
  }

  Future<void> handlePaiement(AppPaiement appPaiement) async {
    stdout.write("Type de paiement (1: Par numéro, 2: Par code marchand) : ");
    final type = stdin.readLineSync();
    String numeroDestinataire = '';
    String codeMarchand = '';
    if (type == '1') {
      stdout.write("Numéro du destinataire : ");
      numeroDestinataire = stdin.readLineSync() ?? '';
      if (!numeroDestinataire.startsWith('+221')) {
        numeroDestinataire = '+221$numeroDestinataire';
      }
    } else if (type == '2') {
      stdout.write("Code marchand : ");
      codeMarchand = stdin.readLineSync() ?? '';
    } else {
      print("Type invalide.");
      return;
    }
    stdout.write("Montant : ");
    final amountStr = stdin.readLineSync();
    final amount = double.tryParse(amountStr ?? '');
    if (amount != null && amount > 0 && (numeroDestinataire.isNotEmpty || codeMarchand.isNotEmpty)) {
      try {
        final response = await appPaiement.paiement(numeroDestinataire, codeMarchand, amount);
        if (response.success && response.data != null) {
          displayPaiementResult(response.data!);
        } else {
          print("Erreur : ${response.message ?? 'Paiement échoué'}");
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