import 'dart:io';
import '../app/AppAuth.dart';
import '../app/AppCompte.dart';
import '../app/AppPaiement.dart';
import '../app/AppTransaction.dart';
import 'AuthMeView.dart';
import 'PaiementView.dart';
import 'TransactionView.dart';
import 'SoldeView.dart';

class Menu {
  static final TransactionView transactionView = TransactionView();
  static final AuthMeView authMeView = AuthMeView();
  static final SoldeView soldeView = SoldeView();
  static final PaiementView paiementView = PaiementView();

  static Future<bool> show(AppAuth appAuth, AppCompte appCompte, AppTransaction appTransaction, AppPaiement appPaiement, String token, String phoneNumber) async {
    print("\n================== Menu ===============");
    print("1 - voir detail ");
    print("2 - Voir solde");
    print("3 - Effectuer un paiement (numéro, code marchand)");
    print("4 - Effectuer une transaction");
    print("5 - Se déconnecter");
    stdout.write("Choisissez une option : ");

    final choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        final me = await appAuth.getAuthMe();
        authMeView.displayUserInfo(me);
        break;
      case '2':
        try {
          final compte = await appCompte.getSolde(phoneNumber);
          soldeView.soldeinfo(compte);
        } catch (e) {
          print("Erreur : $e");
        }
        break;
      case '3':
        await paiementView.handlePaiement(appPaiement);
        break;
      case '4':
        await transactionView.handleTransaction(appTransaction);
        break;
      case '5':
        print("Déconnexion...");
        return false;
      default:
        print("Option invalide.");
    }
    return true;
  }
}

