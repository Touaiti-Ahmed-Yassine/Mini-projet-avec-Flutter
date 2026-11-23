// lib/services/contact_repository.dart
// TP étape 10 : contrat abstrait + implémentation en mémoire pré-remplie

import '../models/contact.dart';

/// Contrat (interface) que tous les dépôts doivent respecter
abstract class ContactRepository {
  Future<List<Contact>> lister();
  Future<Contact> ajouter(Contact c);
  Future<void> supprimer(int id);
}

/// Implémentation en mémoire (pour le Web et les tests)
class InMemoryRepository implements ContactRepository {
  final List<Contact> _data = [];
  int _next = 1;

  InMemoryRepository() {
    // Contacts par défaut conformes au cours et à la maquette
    ajouter(const Contact(nom: 'Trabelsi', prenom: 'Sami', telephone: '98 123 456'));
    ajouter(const Contact(nom: 'Gharbi', prenom: 'Leila', telephone: '22 456 789'));
    ajouter(const Contact(nom: 'Mejri', prenom: 'Youssef', telephone: '55 987 654'));
  }

  @override
  Future<List<Contact>> lister() async => List.of(_data);

  @override
  Future<Contact> ajouter(Contact c) async {
    final x = c.copyWith(id: _next++);
    _data.add(x);
    return x;
  }

  @override
  Future<void> supprimer(int id) async =>
      _data.removeWhere((c) => c.id == id);
}
