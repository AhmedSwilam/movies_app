import 'dart:convert';
import 'dart:developer';

import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();

  factory StorageService() => _instance;

  StorageService._internal();

  late final SharedPreferences _prefs;
  late final encrypt.Encrypter _encrypter;

  bool _isInitialized = false;

  Future<void> init() async {
    if (_isInitialized) return;

    final keyString = dotenv.env['ENCRYPTION_KEY'];
    if (keyString == null || keyString.length != 32) {
      throw Exception('ENCRYPTION_KEY must be exactly 32 characters');
    }

    final key = encrypt.Key.fromUtf8(keyString);
    _encrypter = encrypt.Encrypter(encrypt.AES(key));
    _prefs = await SharedPreferences.getInstance();

    _isInitialized = true;
  }

  String _encrypt(String plainText) {
    final iv = encrypt.IV.fromSecureRandom(16);
    final encrypted = _encrypter.encrypt(plainText, iv: iv);
    final combined = {
      'iv': iv.base64,
      'value': encrypted.base64,
    };
    return 'enc:${base64Encode(utf8.encode(jsonEncode(combined)))}';
  }


  String _decrypt(String encryptedText) {
    try {
      if (!encryptedText.startsWith('enc:')) return '';

      final encoded = encryptedText.replaceFirst('enc:', '');
      final decodedJson = jsonDecode(utf8.decode(base64Decode(encoded)));

      final iv = encrypt.IV.fromBase64(decodedJson['iv']);
      final value = decodedJson['value'];

      return _encrypter.decrypt64(value, iv: iv);
    } catch (e) {
      log('[StorageService] Decryption failed: $e');
      return '';
    }
  }


  Future<void> setString(String key, String value) async {
    await _prefs.setString(key, _encrypt(value));
  }

  Future<String?> getString(String key) async {
    final encrypted = _prefs.getString(key);
    if (encrypted == null) return null;

    if (!encrypted.startsWith('enc:')) {
      log('[StorageService] Skipping unencrypted value');
      await remove(key);
      return null;
    }

    final decrypted = _decrypt(encrypted);
    if (decrypted.isEmpty) {
      log('[StorageService] Corrupted encrypted value. Removing key: $key');
      await remove(key);
      return null;
    }

    return decrypted;
  }

  Future<void> setBool(String key, bool value) =>
      setString(key, value.toString());

  Future<bool?> getBool(String key) async {
    final str = await getString(key);
    return str == null ? null : str.toLowerCase() == 'true';
  }

  Future<void> setInt(String key, int value) =>
      setString(key, value.toString());

  Future<int?> getInt(String key) async {
    final str = await getString(key);
    return str == null ? null : int.tryParse(str);
  }

  Future<void> setDouble(String key, double value) =>
      setString(key, value.toString());

  Future<double?> getDouble(String key) async {
    final str = await getString(key);
    return str == null ? null : double.tryParse(str);
  }

  Future<void> setStringList(String key, List<String> value) =>
      setString(key, jsonEncode(value));

  Future<List<String>?> getStringList(String key) async {
    final str = await getString(key);
    if (str == null) return null;
    try {
      final decoded = jsonDecode(str);
      return decoded is List ? List<String>.from(decoded) : null;
    } catch (_) {
      return null;
    }
  }

  Future<bool> hasKey(String key) async {
    return _prefs.containsKey(key);
  }

  Future<void> remove(String key) async {
    await _prefs.remove(key);
  }

  Future<void> clear() async {
    await _prefs.clear();
  }
}
