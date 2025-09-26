import 'package:flutter/material.dart';
import 'package:notes_app/models/note.dart';

class NoteDetailScreen extends StatefulWidget {
  final String initialText;

  const NoteDetailScreen({super.key, this.initialText = '', Note? note});

  @override
  State<NoteDetailScreen> createState() => _NoteDetailScreenState();
}

class _NoteDetailScreenState extends State<NoteDetailScreen> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialText);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _saveNote() {
    // Pop the screen and return the new text.
    // If the text is empty, it won't be saved.
    Navigator.pop(context, _controller.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.initialText.isEmpty ? 'New Note' : 'Edit Note'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveNote,
            tooltip: 'Save Note',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: TextField(
          controller: _controller,
          maxLines: null, // Allows unlimited lines
          expands: true, // Fills the available space
          keyboardType: TextInputType.multiline,
          decoration: const InputDecoration(
            hintText: 'Enter your note here...',
            border: InputBorder.none,
          ),
          autofocus: true,
        ),
      ),
    );
  }
}
