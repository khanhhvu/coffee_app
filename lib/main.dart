import 'package:coffee_app/model/coffee_model.dart';
import 'package:coffee_app/screens/login_model.dart';
import 'package:coffee_app/screens/signup_model.dart';
import 'package:coffee_app/screens/welcome_app.dart';
import 'package:coffee_app/widget/bottom_bar.dart';
import 'package:coffee_app/widget/favorite.dart';
import 'package:coffee_app/widget/home_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'model/favorite_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => FavoriteProvider())],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Coffee App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: WelcomeApp(),
    );
  }
}
