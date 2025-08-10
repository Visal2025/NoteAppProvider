import 'package:flutter/material.dart';
import 'package:noteapp/note_provider.dart';
import 'package:noteapp/notescreen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
        @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(

    create: (context) => NoteProvider(),
      child: MaterialApp(
        home: NoteScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}