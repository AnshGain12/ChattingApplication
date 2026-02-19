import 'package:flutter/material.dart';

// we will use this screen as a loading screen, this screen will be seen when firebase will bw waiting for the token

class LoadingScreen extends StatelessWidget{
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Chat app'),
      ),
      body: const Center(
        child: Text('Loading...'),
      ),
    );
  }
}