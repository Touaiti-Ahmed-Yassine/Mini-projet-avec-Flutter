// lib/main.dart
// Point d'entrée avec MultiProvider, thèmes et navigation complète conforme aux maquettes

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'theme/app_theme.dart';
import 'services/contact_repository.dart';
import 'services/database_helper.dart';
import 'services/sqlite_repository.dart';
import 'providers/contacts_model.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/home_screen.dart';
import 'screens/add_contact_screen.dart';
import 'screens/detail_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  ContactRepository repo;
  if (kIsWeb) {
    repo = InMemoryRepository();
  } else {
    try {
      final db = await openDb();
      repo = SqliteRepository(db);
    } catch (_) {
      repo = InMemoryRepository();
    }
  }

  runApp(
    MultiProvider(
      providers: [
        Provider<ContactRepository>(create: (_) => repo),
        ChangeNotifierProvider(
          create: (c) {
            final r = c.read<ContactRepository>();
            return ContactsModel(r)..charger();
          },
        ),
      ],
      child: const ContactsApp(),
    ),
  );
}

class ContactsApp extends StatelessWidget {
  const ContactsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contacts App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.light,
      initialRoute: '/',
      routes: {
        '/': (_) => const LoginScreen(),
        '/login': (_) => const LoginScreen(),
        '/signup': (_) => const SignUpScreen(),
        '/home': (_) => const HomeScreen(),
        '/add': (_) => const AddContactScreen(),
        '/detail': (_) => const DetailScreen(),
      },
    );
  }
}
