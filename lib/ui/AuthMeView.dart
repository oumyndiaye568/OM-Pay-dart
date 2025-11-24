import '../models/AuthMeResponse.dart';

class AuthMeView {
  void displayUserInfo(AuthMeResponse me) {
    print("Bonjour ${me.user.prenom} ${me.user.nom} !");
    print("Votre solde : ${me.compte.solde} ${me.compte.devise}");
    print("Dernières transactions :");
    final lastTransactions = me.transactions.take(10);
    for (var tx in lastTransactions) {
      String recipient = '';
      if (tx.recipientPhone != null && tx.recipientName != null) {
        recipient = ' à ${tx.recipientName}  (${tx.recipientPhone})';
      }
      print("- ${tx.type} : ${tx.montant} ${tx.devise}${recipient} le ${tx.dateTransaction.toLocal()}");
    }
  }
}i