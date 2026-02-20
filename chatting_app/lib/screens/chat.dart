import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChatScreen extends StatelessWidget{
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Chat app'),
        actions: [
          IconButton(onPressed: (){
             FirebaseAuth.instance.signOut(); // firebase will clear the authentication token , a new no data event will be emitted
          }, icon: Icon(Icons.exit_to_app, color: Theme.of(context).colorScheme.primary))
        ],
      ),
      body: const Center(
        child: Text('Logged in'),
      ),
    );
  }
}