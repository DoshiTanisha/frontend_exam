import 'package:aqua/services/preferences.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class JwtTokenServices {
  JwtTokenServices._();
  static Future<void> getJWTTokenData() async {
    // Fetches the token from local storage
    String token = await SharedPreferenceServices().getToken();

    // Decodes the payload (e.g., user id, role, expiry) without needing a secret key
    dynamic tokenData = JwtDecoder.decode(token);

    print(tokenData);
  }
}