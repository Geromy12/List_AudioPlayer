import 'package:assignment3/songListScreen.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(Assigment3());
}

class Assigment3 extends StatelessWidget {
  const Assigment3({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: songList(),
    );
  }
}