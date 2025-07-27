import 'package:flutter/material.dart';
import 'package:jay_jawalkar/features/background/views/background_falling.dart';
import 'package:jay_jawalkar/features/mobile/views/mobile_frame.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(children: [BackgroundFalling(), MobileFrame(),]),
    );
  }
}
