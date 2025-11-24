import '../service/PaiementService.dart';
import '../models/ApiResponse.dart';
import '../models/PaiementResult.dart';

class AppPaiement {
  final PaiementService paiementService;

  AppPaiement(this.paiementService);

  Future<ApiResponse<PaiementResult>> paiement(String numeroDestinataire, String codeMarchand, double montant) async {
    return await paiementService.paiement(numeroDestinataire, codeMarchand, montant);
  }
}