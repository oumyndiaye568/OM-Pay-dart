import '../models/Compte.dart';

class SoldeView {
  void soldeinfo(Compte compte) {
    print("Votre solde est de ${compte.solde} ${compte.devise}");
  }
}