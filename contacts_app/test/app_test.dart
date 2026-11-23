// test/app_test.dart
// TP étape 15 : tests unitaires et de widgets

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:contacts_app/models/contact.dart';
import 'package:contacts_app/widgets/contact_card.dart';

// ─── Validateur téléphone (isolé pour tests unitaires) ─────────────────────
String? telephone(String? v) {
  if (v == null || v.trim().isEmpty) return 'Obligatoire';
  return RegExp(r'^\+?[0-9 ]{8,15}$').hasMatch(v) ? null : 'Numéro invalide';
}

void main() {
  // ─── Tests unitaires ──────────────────────────────────────────────────────
  group('Validateur téléphone', () {
    test('numéro valide', () {
      expect(telephone('98123456'), isNull);
    });

    test('numéro invalide : trop court', () {
      expect(telephone('98a'), 'Numéro invalide');
    });

    test('numéro invalide : lettres', () {
      expect(telephone('98a23456'), 'Numéro invalide');
    });

    test('champ vide', () {
      expect(telephone(''), 'Obligatoire');
    });
  });

  // ─── Tests du modèle Contact ──────────────────────────────────────────────
  group('Contact', () {
    final c = Contact(nom: 'Ali', prenom: 'Sami', telephone: '98123456');

    test('nomComplet = prénom + nom', () {
      expect(c.nomComplet, 'Sami Ali');
    });

    test('fromJson reconstruit le contact', () {
      final j = {'id': 1, 'nom': 'Ali', 'prenom': 'Sami', 'telephone': '98'};
      final c2 = Contact.fromJson(j);
      expect(c2.nom, 'Ali');
      expect(c2.prenom, 'Sami');
    });

    test('toJson ne contient pas l\'id', () {
      final j = c.toJson();
      expect(j.containsKey('id'), isFalse);
      expect(j['nom'], 'Ali');
    });

    test('chercher filtre correctement', () {
      final liste = [
        Contact(nom: 'Ali', prenom: 'Sami', telephone: '98'),
        Contact(nom: 'Ben', prenom: 'Leila', telephone: '22'),
      ];
      expect(chercher(liste, 'sami').length, 1);
      expect(chercher(liste, 'xyz').length, 0);
    });
  });

  // ─── Tests de widgets ─────────────────────────────────────────────────────
  group('ContactCard', () {
    testWidgets('affiche le nom complet', (tester) async {
      final c = Contact(nom: 'Ali', prenom: 'Sami', telephone: '98123456');
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: ContactCard(contact: c))));
      expect(find.text('Sami Ali'), findsOneWidget);
    });

    testWidgets('affiche le téléphone', (tester) async {
      final c = Contact(nom: 'Ali', prenom: 'Sami', telephone: '98123456');
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: ContactCard(contact: c))));
      expect(find.text('98123456'), findsOneWidget);
    });

    testWidgets('affiche l\'initiale du prénom', (tester) async {
      final c = Contact(nom: 'Ali', prenom: 'Sami', telephone: '98');
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: ContactCard(contact: c))));
      expect(find.text('S'), findsOneWidget);
    });
  });
}
