import 'package:chatting_app/screens/chat.dart';
import 'package:chatting_app/screens/loading.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:chatting_app/screens/auth.dart';

// flutter pub add add firebase_core
// flutter pub add add firebase_auth

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FlutterChat',
      theme: ThemeData().copyWith(
        colorScheme: ColorScheme.fromSeed(
            seedColor: const Color.fromARGB(255, 63, 17, 177)),
      ),
      debugShowCheckedModeBanner: false,
      home:StreamBuilder(stream: FirebaseAuth.instance.authStateChanges(), builder: (ctx,snapshot){
        if(snapshot.connectionState == ConnectionState.waiting){
          return const LoadingScreen();
        }
        if(snapshot.hasData){
          return  ChatScreen();// firebase will not return any data if we don't have a logged in user
        }
        return const AuthScreen();
      }) // it is capable of producing multiple values
      // builder will get data whenever stream will connect that is give a new value and snapshot will give access to it
    );
  }
}