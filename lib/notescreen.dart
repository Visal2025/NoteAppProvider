import 'package:flutter/material.dart';
import 'package:noteapp/note_provider.dart';
import 'package:provider/provider.dart';

class NoteScreen extends StatefulWidget {
   NoteScreen({super.key});

  @override
  State<NoteScreen> createState() => _NoteScreenState();
}

class _NoteScreenState extends State<NoteScreen> {
  TextEditingController titleController = TextEditingController();
  TextEditingController subtitleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController dateController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("NoteApp"),
      ),
      body: Consumer<NoteProvider>(
        builder: (context, noteProvider, child) {
          return noteProvider.noteList.isEmpty
              ? const Center(child: Text("No notes added yet"))
              : GridView.builder(
                  itemCount: noteProvider.noteList.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Text(noteProvider.noteList[index]['title']),
                                IconButton(
                                  onPressed: () {
                                    noteProvider.deleteNote(index);
                                  },
                                  icon: const Icon(Icons.delete),
                                ),
                              ],
                            ),
                            Text(noteProvider.noteList[index]['subtitle']),
                            Text(noteProvider.noteList[index]['description']),
                            Text(noteProvider.noteList[index]['date']),
                          ],
                        ),
                      ),
                    );
                  },
                );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (BuildContext context) {
              return Container(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(
                        labelText: "Title",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: subtitleController,
                      decoration: const InputDecoration(
                        labelText: "Subtitle",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: descriptionController,
                      decoration: const InputDecoration(
                        labelText: "Description",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: dateController,
                      decoration: const InputDecoration(
                        labelText: "Date",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            if (titleController.text.isNotEmpty &&
                                subtitleController.text.isNotEmpty &&
                                descriptionController.text.isNotEmpty &&
                                dateController.text.isNotEmpty) {
                              Provider.of<NoteProvider>(context, listen: false)
                                  .addNote(
                                titleController.text,
                                subtitleController.text,
                                descriptionController.text,
                                dateController.text,
                              );
                              titleController.clear();
                              subtitleController.clear();
                              descriptionController.clear();
                              dateController.clear();
                              Navigator.pop(context);
                            }
                          },
                          child: const Text("Add"),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text("Cancel"),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
