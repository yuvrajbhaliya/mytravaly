import 'package:mytravaly/shared/shared_pref_service.dart';

class AccessToken {
  static String? token;

  static Future<Future<bool>> setValue(String val) async {
    token = val;
    var status = SharedPreferenceUtil.putString('token', val);
    return status;
  }

  static Future<String?> getValue() async {
    if (token != null) {
      return token;
    } else {
      token = SharedPreferenceUtil.getString('token');
      if (token != null) {
        return token;
      } else {
        return null;
      }
    }
  }

  static void clearData() {
    token = null;
    SharedPreferenceUtil.remove('token');
  }
}
