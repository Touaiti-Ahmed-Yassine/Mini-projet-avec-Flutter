// lib/models/contact.dart
// TP étape 1 & 10 : modèle Contact complet avec null safety

class Contact {
  final int? id;
  final String nom;
  final String prenom;
  final String telephone;

  const Contact({
    this.id,
    required this.nom,
    required this.prenom,
    required this.telephone,
  });

  /// Getter nomComplet : prénom suivi du nom
  String get nomComplet => '$prenom $nom';

  /// copyWith : crée une copie avec un ou plusieurs champs modifiés
  Contact copyWith({
    int? id,
    String? nom,
    String? prenom,
    String? telephone,
  }) =>
      Contact(
        id: id ?? this.id,
        nom: nom ?? this.nom,
        prenom: prenom ?? this.prenom,
        telephone: telephone ?? this.telephone,
      );

  /// fromJson : construit un Contact depuis un Map (API ou SQLite)
  factory Contact.fromJson(Map<String, dynamic> j) {
    return Contact(
      id: j['id'] as int?,
      nom: j['nom'] as String,
      prenom: j['prenom'] as String,
      telephone: j['telephone'] as String,
    );
  }

  /// toJson : convertit en Map pour l'API ou SQLite
  /// (sans l'id car auto-incrémenté en base)
  Map<String, dynamic> toJson() => {
        'nom': nom,
        'prenom': prenom,
        'telephone': telephone,
      };

  @override
  bool operator ==(Object other) =>
      other is Contact && other.id == id && other.telephone == telephone;

  @override
  int get hashCode => Object.hash(id, telephone);
}

/// Fonction utilitaire de recherche dans une liste
List<Contact> chercher(List<Contact> liste, String q) {
  final m = q.toLowerCase();
  return liste.where((c) => c.nomComplet.toLowerCase().contains(m)).toList();
}
