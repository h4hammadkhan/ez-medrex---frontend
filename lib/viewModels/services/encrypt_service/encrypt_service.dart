import 'dart:developer';

import 'package:encrypt/encrypt.dart';

class AESEncrypt {
  static const String encryptionKey =
      "d1f3a5b79e8c4d2f6a1b0c8e3f7d5e2a4c6b9f0d1e3a7c8b5f6d9e0a2b3c4d7f";
  static const int ivLength = 16;

  static String decrypt(String encryptedText) {
    try {
      // Split IV and encrypted data
      List<String> parts = encryptedText.split(':');
      if (parts.length != 2) throw Exception("Invalid encrypted data format");

      final iv = IV.fromBase16(parts[0]); // Extract IV
      final encryptedData = parts[1];

      // Convert key to bytes
      final key = Key.fromBase16(encryptionKey);

      // AES decryption setup
      final encrypter = Encrypter(AES(key, mode: AESMode.cbc));

      // Decrypt
      final decrypted =
          encrypter.decrypt(Encrypted.fromBase16(encryptedData), iv: iv);

      return decrypted;
    } catch (e) {
      log("Decryption error: $e");
      return "Decryption failed";
    }
  }

  static String encrypt(String plainText) {
    try {
      // Convert key to bytes
      final key = Key.fromBase16(encryptionKey);

      // Generate a random IV
      final iv = IV.fromLength(ivLength);

      // AES encryption setup
      final encrypter = Encrypter(AES(key, mode: AESMode.cbc));

      // Encrypt
      final encrypted = encrypter.encrypt(plainText, iv: iv);

      // Combine IV and encrypted data
      return "${iv.base16}:${encrypted.base16}";
    } catch (e) {
      log("Encryption error: $e");
      return "Encryption failed";
    }
  }
}
