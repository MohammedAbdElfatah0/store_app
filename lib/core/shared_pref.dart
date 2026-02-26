import 'package:shared_preferences/shared_preferences.dart';

import 'constant/key.dart';

class SharedPref {
  const SharedPref._();
  static final SharedPref instance = SharedPref._();
  static SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

 static void saveToken({required String accesstoken,required String refreshToken}) {
    _prefs?.setString(Keys.accessToken.name, accesstoken);
    _prefs?.setString(Keys.refreshToken.name, refreshToken);
  }

  static String? getToken() {
    return _prefs?.getString(Keys.accessToken.name);
  }
}
