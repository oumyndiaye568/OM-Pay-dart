
import '../service/AuthMeService.dart';
import '../models/AuthMeResponse.dart';

class AppAuth {
  final AuthMeService authme;

  AppAuth(this.authme);

      Future<AuthMeResponse> getAuthMe() async {
        return await authme.getAuthMe();
      }

}