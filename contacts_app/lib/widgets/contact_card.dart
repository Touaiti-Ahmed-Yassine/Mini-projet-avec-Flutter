// lib/widgets/contact_card.dart
// Widget carte contact conforme exactement à la maquette du cours (Image 2)

import 'package:flutter/material.dart';
import '../models/contact.dart';

class ContactCard extends StatelessWidget {
  final Contact contact;

  const ContactCard({super.key, required this.contact});

  static const Color primaryBlue = Color(0xFF0073C6);
  static const Color cardBg = Color(0xFFE8F2FA);

  @override
  Widget build(BuildContext context) {
    // Initiale du prénom (ou nom)
    final initiale = contact.prenom.trim().isNotEmpty
        ? contact.prenom.trim()[0].toUpperCase()
        : (contact.nom.trim().isNotEmpty ? contact.nom.trim()[0].toUpperCase() : '?');

    return Card(
      elevation: 0,
      color: cardBg,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          // Navigation vers le détail
          Navigator.pushNamed(context, '/detail', arguments: contact);
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              // Avatar circulaire bleu avec initiale blanche
              CircleAvatar(
                radius: 24,
                backgroundColor: primaryBlue,
                child: Text(
                  initiale,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
              const SizedBox(width: 16),

              // Informations du contact : Nom complet et Téléphone
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      contact.nomComplet,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF15294A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      contact.telephone,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF2C3E50),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
