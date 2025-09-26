class Note {
  String id;
  String title;
  String body;
  DateTime date;

  Note({
    required this.id,
    required this.title,
    required this.body,
    required this.date,
  });

  // Factory constructor to create a Note from a map (JSON object)
  factory Note.fromJson(Map<String, dynamic> jsonData) {
    return Note(
      id: jsonData['id'],
      title: jsonData['title'],
      body: jsonData['body'],
      date: DateTime.parse(jsonData['date']),
    );
  }

  // Method to convert a Note object to a map (JSON object)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'date': date.toIso8601String(), // Store date as a string
    };
  }
}
