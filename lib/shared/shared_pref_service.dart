import 'package:shared_preferences/shared_preferences.dart';
import 'package:synchronized/synchronized.dart';

class SharedPreferenceUtil {
  static SharedPreferenceUtil? _singleton;
  static late SharedPreferences _prefs;
  static final Lock _lock = Lock();

  static Future<SharedPreferenceUtil> getInstance() async {
    if (_singleton == null) {
      await _lock.synchronized(() async {
        if (_singleton == null) {
          // keep local instance till it is fully initialized.
          var singleton = SharedPreferenceUtil._();
          await singleton._init();
          _singleton = singleton;
        }
      });
    }
    return _singleton!;
  }

  SharedPreferenceUtil._();

  Future _init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<bool> setIsIntroDone(String key, bool value) async {
    var prefs = _prefs;
    return prefs.setBool(key, value);
  }

  // get String?
  static String? getString(String key, {String? defValue}) {
    if (_prefs == null) return defValue;
    return _prefs.getString(key) ?? defValue;
  }

  // put String?
  static Future<bool> putString(String key, String value) {
    return _prefs.setString(key, value);
  }

  // get bool
  static bool getBool(String key, {bool defValue = false}) {
    if (_prefs == null) return defValue;
    return _prefs.getBool(key) ?? defValue;
  }

  // put bool
  static Future<bool> putBool(String key, bool value) {
    return _prefs.setBool(key, value);
  }

  // get int
  static int getInt(String key, {int defValue = 0}) {
    if (_prefs == null) return defValue;
    return _prefs.getInt(key) ?? defValue;
  }

  // put int.
  static Future<bool> putInt(String key, int value) {
    return _prefs.setInt(key, value);
  }

  // get double
  static double getDouble(String key, {double defValue = 0.0}) {
    if (_prefs == null) return defValue;
    return _prefs.getDouble(key) ?? defValue;
  }

  // put double
  static Future<bool> putDouble(String key, double value) {
    return _prefs.setDouble(key, value);
  }

  // have key
  static bool haveKey(String? key) {
    return _prefs.getKeys().contains(key);
  }

  // get keys
  static Set<String?> getKeys() {
    return _prefs.getKeys();
  }

  // remove
  static Future<bool> remove(String key) {
    return _prefs.remove(key);
  }

  // clear
  static Future<bool> clear() {
    return _prefs.clear();
  }

  //Sp is initialized
  static bool isInitialized() {
    return _prefs != null;
  }
}
