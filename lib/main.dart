import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:mytravaly/shared/shared_pref_service.dart';
import 'package:provider/provider.dart';

import 'feature/home_screen.dart';
import 'feature/sign_in_screen.dart';
import 'providers/auth_provider.dart';
import 'providers/hotel_provider.dart';
import 'providers/search_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await SharedPreferenceUtil.getInstance();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => HotelProvider()),
        ChangeNotifierProvider(create: (_) => SearchProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context,listen: true);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hotel Finder',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: auth.getToken() == null
          ? const SignInScreen()
          : const HotelScreen(),
    );
  }
}
