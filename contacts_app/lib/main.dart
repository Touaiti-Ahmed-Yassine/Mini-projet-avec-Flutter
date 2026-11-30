
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'services/rest_repository.dart';
import 'services/contact_repository.dart';
import 'providers/contacts_model.dart';
import 'theme/app_theme.dart';

import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/home_screen.dart';
import 'screens/add_contact_screen.dart';
import 'screens/detail_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final ContactRepository repo = RestRepository();

  runApp(
    MultiProvider(
      providers: [
        Provider<ContactRepository>(
          create: (_) => repo,
        ),
        ChangeNotifierProvider(
          create: (context) {
            final repository = context.read<ContactRepository>();
            return ContactsModel(repository)..charger();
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
