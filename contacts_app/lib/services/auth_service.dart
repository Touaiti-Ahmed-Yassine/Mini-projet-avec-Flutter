// lib/services/auth_service.dart
// Service d'authentification pour l'étape 17 (FastAPI + JWT + Inscription)

import 'dart:async';
import 'dart:convert';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;

class AuthException implements Exception {
  final String message;
  final bool isServerUnreachable;
  AuthException(this.message, {this.isServerUnreachable = false});

  @override
  String toString() => message;
}

class AuthService {
  static String get _defaultHost {
    if (kIsWeb) return '127.0.0.1';
    try {
      if (Platform.isAndroid) return '10.0.2.2';
    } catch (_) {}
    return '127.0.0.1';
  }

  static String? token;
  static String? userEmail;

  /// Exécute une requête POST avec repli automatique (127.0.0.1 puis localhost)
  static Future<http.Response> _post(String endpoint, Map<String, dynamic> data) async {
    final hosts = kIsWeb ? [_defaultHost, 'localhost'] : [_defaultHost];
    Exception? lastError;

    for (final host in hosts) {
      try {
        final url = Uri.parse('http://$host:8000$endpoint');
        final response = await http
            .post(
              url,
              headers: {'Content-Type': 'application/json'},
              body: json.encode(data),
            )
            .timeout(const Duration(seconds: 4));
        return response;
      } catch (e) {
        lastError = e is Exception ? e : Exception(e.toString());
      }
    }
    throw lastError ?? Exception('Connexion impossible');
  }

  /// Tente la connexion auprès de FastAPI
  static Future<void> login(String username, String password) async {
    try {
      final response = await _post('/login', {
        'username': username.trim().toLowerCase(),
        'password': password,
      });

      if (response.statusCode == 200) {
        final data = json.decode(utf8.decode(response.bodyBytes));
        token = data['token'] as String?;
        userEmail = data['username'] as String?;
        return;
      } else if (response.statusCode == 400 || response.statusCode == 401) {
        throw AuthException('Identifiants incorrects');
      } else {
        throw AuthException('Erreur serveur (${response.statusCode})');
      }
    } on AuthException {
      rethrow;
    } on TimeoutException {
      throw AuthException('Serveur FastAPI injoignable', isServerUnreachable: true);
    } catch (_) {
      throw AuthException('Serveur FastAPI injoignable', isServerUnreachable: true);
    }
  }

  /// Crée un compte dans la base de données SQLite via FastAPI
  static Future<void> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _post('/register', {
        'email': email.trim().toLowerCase(),
        'password': password,
        'prenom': firstName.trim(),
        'nom': lastName.trim(),
      });

      if (response.statusCode == 200 || response.statusCode == 201) {
        return;
      } else {
        final data = json.decode(utf8.decode(response.bodyBytes));
        throw AuthException(data['detail'] ?? 'Erreur lors de l\'inscription');
      }
    } on AuthException {
      rethrow;
    } on TimeoutException {
      throw AuthException('Serveur FastAPI injoignable', isServerUnreachable: true);
    } catch (_) {
      throw AuthException('Serveur FastAPI injoignable', isServerUnreachable: true);
    }
  }
}
