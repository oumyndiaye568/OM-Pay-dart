import 'AppAuth.dart';
import 'AppCompte.dart';
import 'AppTransaction.dart';
import 'AppPaiement.dart';
import '../service/UserService.dart';
import '../service/AuthService.dart';
import '../ui/LoginView.dart';
import '../ui/Menu.dart';
import '../di/dependency_injector.dart';

class App {
  final UserService userService = UserService();
  final LoginView loginView = LoginView();

  Future<void> run() async {
    try {
      final phoneNumber = loginView.promptPhoneNumber();
      if (phoneNumber == null) return;

      final otp = await userService.sendOtp(phoneNumber);
      loginView.displayOtpSent(otp);

      final enteredOtp = loginView.promptOtp();
      await userService.verifyOtp(enteredOtp);

      final token = userService.accessToken;
      if (token == null) {
        loginView.displayError("Token non obtenu");
        return;
      }
  
      // Définir les tokens dans AuthService
      final authService = AuthService();
      authService.setTokens(token, userService.refreshToken!);
  
      loginView.displayLoginSuccess();
  
      final di = DependencyInjector();
      final appAuth = AppAuth(di.getAuthMeService());
      final appCompte = AppCompte(di.getCompteService());
      final appTransaction = AppTransaction(di.getTransactionService());
      final appPaiement = AppPaiement(di.getPaiementService());

      while (await Menu.show(appAuth, appCompte, appTransaction, appPaiement, token, phoneNumber)) {
        // Continue the loop
      }
    } catch (e) {
      loginView.displayError(e.toString());
    }
  }
}
