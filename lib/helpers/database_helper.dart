import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/note.dart';

class DatabaseHelper {
  static const _notesKey = 'notes';
  final _uuid = const Uuid();

  // Get all notes
  Future<List<Note>> getNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final notesStringList = prefs.getStringList(_notesKey);

    if (notesStringList == null) {
      return [];
    }

    return notesStringList.map((noteJson) {
      final decodedJson = jsonDecode(noteJson) as Map<String, dynamic>;
      return Note.fromJson(decodedJson);
    }).toList();
  }

  // Save a note (handles both create and update)
  Future<void> saveNote(Note note) async {
    final prefs = await SharedPreferences.getInstance();
    List<Note> notes = await getNotes();

    // If the note has an empty ID, it's a new note
    if (note.id.isEmpty) {
      note.id = _uuid.v4(); // Assign a unique ID
      note.date = DateTime.now(); // Set the current date
      notes.add(note);
    } else {
      // It's an existing note, find it and update it
      final index = notes.indexWhere((n) => n.id == note.id);
      if (index != -1) {
        notes[index] = note;
        notes[index].date = DateTime.now(); // Update the date on edit
      }
    }

    // Convert the list of Note objects to a list of JSON strings
    final notesJson = notes.map((note) => jsonEncode(note.toJson())).toList();
    await prefs.setStringList(_notesKey, notesJson);
  }

  // Delete a note by its IDd
  Future<void> deleteNote(String id) async {
    final prefs = await SharedPreferences.getInstance();
    List<Note> notes = await getNotes();

    notes.removeWhere((note) => note.id == id);

    final notesJson = notes.map((note) => jsonEncode(note.toJson())).toList();
    await prefs.setStringList(_notesKey, notesJson);
  }
}
