// test/contacts_test.dart
// TP étape 15 : tests unitaires du modèle et de la recherche (Slide 243)

import 'package:flutter_test/flutter_test.dart';
import 'package:contacts_app/models/contact.dart';

void main() {
  final liste = [
    const Contact(nom: 'Trabelsi', prenom: 'Sami', telephone: '98123456'),
    const Contact(nom: 'Gharbi', prenom: 'Leila', telephone: '22456789'),
  ];

  test('chercher trouve par nom', () {
    expect(chercher(liste, 'tra'), hasLength(1));
  });

  test('chercher ignore la casse', () {
    expect(chercher(liste, 'SAMI'), isNotEmpty);
  });
}
