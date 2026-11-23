// lib/screens/detail_screen.dart
// TP étape 9 : écran de détail d'un contact

import 'package:flutter/material.dart';
import '../models/contact.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  static const Color primaryBlue = Color(0xFF0073C6);
  static const Color backgroundColor = Color(0xFFEBF4FB);

  @override
  Widget build(BuildContext context) {
    final contact = ModalRoute.of(context)!.settings.arguments as Contact;

    final initiale = contact.prenom.trim().isNotEmpty
        ? contact.prenom.trim()[0].toUpperCase()
        : (contact.nom.trim().isNotEmpty ? contact.nom.trim()[0].toUpperCase() : '?');

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(contact.nomComplet, style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: CircleAvatar(
                      radius: 46,
                      backgroundColor: primaryBlue,
                      child: Text(
                        initiale,
                        style: const TextStyle(
                          fontSize: 38,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  Card(
                    elevation: 0,
                    color: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          _InfoRow(icon: Icons.person, label: 'Prénom', value: contact.prenom),
                          const Divider(),
                          _InfoRow(icon: Icons.person_outline, label: 'Nom', value: contact.nom),
                          const Divider(),
                          _InfoRow(icon: Icons.phone, label: 'Téléphone', value: contact.telephone),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.call),
                      label: const Text('Appeler', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2E7D32),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Appel de ${contact.telephone}…')),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF0073C6)),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              Text(value, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: Color(0xFF1B2A4A))),
            ],
          ),
        ],
      ),
    );
  }
}
