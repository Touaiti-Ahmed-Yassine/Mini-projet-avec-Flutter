// lib/services/sqlite_repository.dart
// TP étape 12 : dépôt SQLite qui implémente le contrat

import 'package:sqflite/sqflite.dart';
import '../models/contact.dart';
import 'contact_repository.dart';

class SqliteRepository implements ContactRepository {
  final Database db;
  SqliteRepository(this.db);

  @override
  Future<List<Contact>> lister() async {
    final r = await db.query('persons', orderBy: 'nom');
    return r.map(Contact.fromJson).toList();
  }

  @override
  Future<Contact> ajouter(Contact c) async {
    try {
      final id = await db.insert('persons', c.toJson());
      return c.copyWith(id: id);
    } on DatabaseException {
      throw Exception('Numéro déjà utilisé');
    }
  }

  @override
  Future<void> supprimer(int id) async {
    await db.delete('persons', where: 'id = ?', whereArgs: [id]);
  }

  /// Recherche SQL avec LIKE
  Future<List<Contact>> chercher(String q) async {
    final rows = await db.query(
      'persons',
      where: 'nom LIKE ?',
      whereArgs: ['%$q%'],
      orderBy: 'nom',
    );
    return rows.map(Contact.fromJson).toList();
  }
}
