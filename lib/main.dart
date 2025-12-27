import 'package:digital_blood_bank_2296/util/appstyles.dart';
import 'package:digital_blood_bank_2296/routes/routes.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'firebase_options.dart';


void main () async {
  // REQUIRED for async + Firebase
  WidgetsFlutterBinding.ensureInitialized();

  // 🔥 Firebase initialization (THIS LINE YOU ASKED ABOUT)
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.android,
  );

  // Run app AFTER Firebase is ready
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      routerConfig: ref.watch(goRouterProvider),
      title: 'Digital Blood Bank',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Appstyles.mainColor,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Appstyles.mainColor,
          centerTitle: true,
          iconTheme: IconThemeData(color: Colors.white),
        ),
      ),
    );
  }
}
