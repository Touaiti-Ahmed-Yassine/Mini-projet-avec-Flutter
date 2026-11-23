// lib/services/rest_repository.dart
// TP étape 13 : Dépôt REST connecté à l'API FastAPI

import 'dart:convert';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;
import '../models/contact.dart';
import 'contact_repository.dart';

class RestRepository implements ContactRepository {
  static String get base {
    if (kIsWeb) return 'http://127.0.0.1:8000/personnes';
    try {
      if (Platform.isAndroid) return 'http://10.0.2.2:8000/personnes';
    } catch (_) {}
    return 'http://127.0.0.1:8000/personnes';
  }

  dynamic _decode(http.Response r) => json.decode(utf8.decode(r.bodyBytes));

  @override
  Future<List<Contact>> lister() async {
    final r = await http.get(Uri.parse(base));
    if (r.statusCode != 200) throw Exception('Erreur serveur');
    final List data = _decode(r);
    return data.map((j) => Contact.fromJson(j)).toList();
  }

  @override
  Future<Contact> ajouter(Contact c) async {
    final r = await http.post(
      Uri.parse(base),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(c.toJson()),
    );
    final b = _decode(r);
    if (r.statusCode != 200 && r.statusCode != 201) {
      throw Exception(b['detail'] ?? 'Erreur lors de l\'ajout');
    }
    return Contact.fromJson(b);
  }

  @override
  Future<void> supprimer(int id) async {
    final r = await http.delete(Uri.parse('$base/$id'));
    if (r.statusCode != 200) throw Exception('Erreur suppression');
  }
}
