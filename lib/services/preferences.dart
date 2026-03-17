import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceServices {
  SharedPreferences? _preferences;

  Future<void> initPreferences() async {
    _preferences ??= await SharedPreferences.getInstance();
  }

  Future<void> saveToken(String token) async {
    await initPreferences(); // Added await here to prevent null errors
    await _preferences!.setString('token', token);
  }

  Future<String> getToken() async {
    await initPreferences(); // Added await here to prevent null errors
    return _preferences!.getString('token') ?? '';
  }
}