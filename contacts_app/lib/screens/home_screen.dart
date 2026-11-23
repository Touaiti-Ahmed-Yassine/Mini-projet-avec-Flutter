// lib/screens/home_screen.dart
// Écran "Liste des Contacts" conforme exactement à la maquette du cours (Image 2)

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/contact.dart';
import '../providers/contacts_model.dart';
import '../widgets/contact_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const Color primaryBlue = Color(0xFF0073C6);
  static const Color backgroundColor = Color(0xFFEBF4FB);
  static const Color fabColor = Color(0xFF00B4F5);

  /// Supprime un contact avec confirmation
  Future<void> _supprimer(Contact c, ContactsModel model) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Supprimer'),
        content: Text('Supprimer ${c.nomComplet} ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Supprimer', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (ok == true) {
      await model.supprimer(c.id!);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${c.nomComplet} supprimé')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final model = context.watch<ContactsModel>();

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Liste des Contacts',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false, // Pas de bouton retour vers login par défaut
        actions: [
          IconButton(
            tooltip: 'Déconnexion',
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 550),
            child: model.loading
                ? const Center(child: CircularProgressIndicator(color: primaryBlue))
                : model.erreur != null
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.error, color: Colors.red, size: 48),
                            const SizedBox(height: 8),
                            Text(model.erreur!),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: () => model.charger(),
                              child: const Text('Réessayer'),
                            ),
                          ],
                        ),
                      )
                    : model.items.isEmpty
                        ? const Center(
                            child: Text(
                              'Aucun contact.\nAppuyez sur + pour en ajouter.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.grey, fontSize: 16),
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            itemCount: model.items.length,
                            itemBuilder: (ctx, i) {
                              final c = model.items[i];
                              return Dismissible(
                                key: ValueKey(c.id ?? i),
                                direction: DismissDirection.endToStart,
                                background: Container(
                                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  alignment: Alignment.centerRight,
                                  padding: const EdgeInsets.only(right: 20),
                                  child: const Icon(Icons.delete, color: Colors.white),
                                ),
                                confirmDismiss: (_) async {
                                  await _supprimer(c, model);
                                  return false;
                                },
                                child: ContactCard(contact: c),
                              );
                            },
                          ),
          ),
        ),
      ),
      // Bouton Flottant circulaire bleu ciel avec icône noire conforme à l'Image 2
      floatingActionButton: SizedBox(
        width: 62,
        height: 62,
        child: FloatingActionButton(
          elevation: 2,
          backgroundColor: fabColor,
          shape: const CircleBorder(),
          onPressed: () async {
            final c = await Navigator.pushNamed(context, '/add');
            if (c is Contact && context.mounted) {
              context.read<ContactsModel>().ajouter(c);
            }
          },
          child: const Icon(
            Icons.add,
            color: Colors.black,
            size: 34,
          ),
        ),
      ),
    );
  }
}
