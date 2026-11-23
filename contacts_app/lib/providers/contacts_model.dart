// lib/providers/contacts_model.dart
// TP étape 14 : ChangeNotifier (Provider) pour gérer l'état global

import 'package:flutter/material.dart';
import '../models/contact.dart';
import '../services/contact_repository.dart';

class ContactsModel extends ChangeNotifier {
  final ContactRepository repo;
  ContactsModel(this.repo);

  List<Contact> items = [];
  bool loading = false;
  String? erreur;

  /// Charge tous les contacts depuis le dépôt
  Future<void> charger() async {
    loading = true;
    erreur = null;
    notifyListeners();
    try {
      items = await repo.lister();
    } catch (e) {
      erreur = e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  /// Ajoute un contact puis recharge la liste
  Future<void> ajouter(Contact c) async {
    try {
      await repo.ajouter(c);
      await charger();
    } catch (e) {
      erreur = e.toString();
      notifyListeners();
    }
  }

  /// Supprime un contact puis recharge la liste
  Future<void> supprimer(int id) async {
    try {
      await repo.supprimer(id);
      await charger();
    } catch (e) {
      erreur = e.toString();
      notifyListeners();
    }
  }
}
