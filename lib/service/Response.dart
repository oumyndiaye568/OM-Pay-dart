import 'dart:convert';
import 'package:http/http.dart' as http;

class Response {


static Map<String, dynamic> handle(http.Response response) {
  if (response.statusCode == 200 || response.statusCode == 201) {
    return jsonDecode(response.body);
  } else {
    try {
      final errorData = jsonDecode(response.body);
      final message = errorData['message'] ?? 'Erreur inconnue';
      return {
        'success': false,
        'message': message,
        'statusCode': response.statusCode,
      };
    } catch (_) {
      return {
        'success': false,
        'message': 'Erreur HTTP ${response.statusCode}: ${response.body}',
        'statusCode': response.statusCode,
      };
    }
  }
}

}

