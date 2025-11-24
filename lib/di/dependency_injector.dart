import '../service/PaiementService.dart';
import '../service/TransactionService.dart';
import '../service/CompteService.dart';
import '../service/AuthMeService.dart';
import '../service/UserService.dart';
import '../service/AuthService.dart';

class DependencyInjector {
  // Singletons pour les services
  PaiementService? _paiementService;
  TransactionService? _transactionService;
  CompteService? _compteService;
  AuthMeService? _authMeService;
  UserService? _userService;
  AuthService? _authService;

  PaiementService getPaiementService() {
    _paiementService ??= PaiementService();
    return _paiementService!;
  }

  TransactionService getTransactionService() {
    _transactionService ??= TransactionService();
    return _transactionService!;
  }

  CompteService getCompteService() {
    _compteService ??= CompteService();
    return _compteService!;
  }

  AuthMeService getAuthMeService() {
    _authMeService ??= AuthMeService();
    return _authMeService!;
  }

  UserService getUserService() {
    _userService ??= UserService();
    return _userService!;
  }

  AuthService getAuthService() {
    _authService ??= AuthService();
    return _authService!;
  }
}