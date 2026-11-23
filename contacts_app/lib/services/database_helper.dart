// lib/services/database_helper.dart
// TP étape 12 : helper SQLite avec sqflite

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

/// Ouvre (ou crée) la base de données SQLite contacts.db
Future<Database> openDb() async {
  final dir = await getDatabasesPath();
  return openDatabase(
    join(dir, 'contacts.db'),
    version: 1,
    onCreate: (db, v) async {
      await db.execute(
        'CREATE TABLE persons('
        'id INTEGER PRIMARY KEY AUTOINCREMENT,'
        ' nom TEXT,'
        ' prenom TEXT,'
        ' telephone TEXT UNIQUE'
        ')',
      );
      // Insertion des contacts initiaux conformes au cours
      await db.insert('persons', {'nom': 'Trabelsi', 'prenom': 'Sami', 'telephone': '98 123 456'});
      await db.insert('persons', {'nom': 'Gharbi', 'prenom': 'Leila', 'telephone': '22 456 789'});
      await db.insert('persons', {'nom': 'Mejri', 'prenom': 'Youssef', 'telephone': '55 987 654'});
    },
  );
}
