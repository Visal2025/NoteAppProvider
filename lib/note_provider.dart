import 'package:flutter/material.dart';

class NoteProvider extends ChangeNotifier{
  List<Map<String, dynamic>> _noteList = [];

   List<Map<String, dynamic>> get noteList => _noteList;

   void addNote(String title,String subtitle,String description,String date){
    _noteList.add({
      'title':title,
      'subtitle':subtitle,
      'description':description,
      'date':date

    });
   }

  void deleteNote(int index) {
    _noteList.removeAt(index);
    notifyListeners();
  }


}