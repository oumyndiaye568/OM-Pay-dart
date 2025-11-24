import '../service/CompteService.dart';
import '../models/Compte.dart';

class AppCompte {
  final CompteService compteService;

  AppCompte(this.compteService);

  Future<Compte> getSolde(String phoneNumber) async {
    return await compteService.getSolde(phoneNumber);
  }
}