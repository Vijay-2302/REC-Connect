import 'package:flutter/material.dart';
import 'package:rec_connect/screens/home_screen.dart';
import 'package:rec_connect/screens/login_screen.dart';
import 'package:rec_connect/screens/main_screen.dart';
import 'package:rec_connect/screens/profile_screen.dart';
import 'package:rec_connect/screens/add_event_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(RecConnect());
}

class RecConnect extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'REC Connect',
      debugShowCheckedModeBanner: false,
      initialRoute: LoginScreen.id,
      routes: {
        LoginScreen.id: (context) => LoginScreen(),
        MainScreen.id: (context) => MainScreen(),
        HomeScreen.id: (context) => HomeScreen(),
        Profile.id: (context) => Profile(),
        AddEventScreen.id: (context) => AddEventScreen(),
      },
    );
  }
}
