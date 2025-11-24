import 'dart:io';
import '../messages/ErrorMessages.dart';
import '../messages/SuccessMessage.dart';

class LoginView {
  String? promptPhoneNumber() {
    stdout.write("Entrez votre numéro de téléphone : ");
    String? phoneNumber = stdin.readLineSync();
    if (phoneNumber != null && !phoneNumber.startsWith('+221')) {
      phoneNumber = '+221$phoneNumber';
    }
    return phoneNumber;
  }

  void displayOtpSent(String otp) {
    print("OTP envoyé : $otp");
  }

  String promptOtp() {
    stdout.write("Entrez l'OTP reçu : ");
    final enteredOtp = stdin.readLineSync() ?? "";
    return enteredOtp;
  }

  void displayLoginSuccess() {
    print(SuccessMessages.loginSuccess);
  }

  void displayError(String errorMessage) {
    print("Erreur : $errorMessage");
  }
}