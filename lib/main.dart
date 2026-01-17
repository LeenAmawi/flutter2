import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'firebase_options.dart';

// screens
import 'screens/home.dart';
import 'screens/welcome.dart';
import 'screens/signup.dart';
import 'screens/cups.dart';
import 'screens/changePassword.dart';
import 'screens/sales.dart';
import 'screens/coffee.dart';
import 'screens/packages.dart';
import 'screens/accessories.dart';
import 'screens/whatIsNew.dart';
import 'screens/account_settings.dart';

// features
import 'features/search.dart';
import 'features/checkout.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // ✅ نفس فكرة rosestore: يعتمد على authStateChanges
      home:  AuthGate(),

      theme: ThemeData(
        textTheme: GoogleFonts.pacificoTextTheme(),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.lime[900],
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding:  EdgeInsets.symmetric(horizontal: 20),
            textStyle:  TextStyle(fontSize: 16),
          ),
        ),
      ),

      routes: {
        '/welcome': (context) =>  WelcomePage(),
        '/home': (context) => HomePage(),
        '/signup': (context) =>  SignupPage(),

        '/cups': (context) =>  CupsPage(),
        '/coffee': (context) => CoffeePage(),
        '/packages': (context) => PackagesPage(),
        '/sales': (context) =>  SalesPage(),
        '/Accessories': (context) => accessories(),
        "/What's New": (context) => whatIsNew(),

        '/search': (context) =>  Search(),
        '/changePassword': (context) => ChangePasswordPage(),
        '/checkout': (context) =>  CheckoutPage(),

        '/account': (context) =>  AccountSettingsPage(),
      },
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // تحميل
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // إذا في Error
        if (snapshot.hasError) {
          return Scaffold(
            body: Center(child: Text('Auth Error: ${snapshot.error}')),
          );
        }

        // إذا المستخدم مسجل دخول => Home
        if (snapshot.data != null) {
          return HomePage();
        }

        // غير هيك => Welcome
        return  WelcomePage();
      },
    );
  }
}
