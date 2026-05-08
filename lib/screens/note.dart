import 'package:kodein_note_app/screens/note_database.dart'; // Pastikan path ini sesuai dengan lokasi file database kamu

class Note {
  final int? id;
  final String title;
  final String content;
  final String imagePath;
  final DateTime date;

  Note({
    this.id,
    required this.title,
    required this.content,
    required this.imagePath,
    required this.date,
  });

  Note copyWith({
    int? id,
    String? title,
    String? content,
    String? imagePath,
    DateTime? date,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      imagePath: imagePath ?? this.imagePath,
      date: date ?? this.date,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'imagePath': imagePath,
      'date': date.toIso8601String(),
    };
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      title: map['title'],
      content: map['content'],
      imagePath: map['imagePath'],
      date: DateTime.parse(map['date']),
    );
  }

  /// 🔸 Simpan note (insert jika id null, update jika id tidak null)
  Future<void> save() async {
    if (id == null) {
      await NoteDatabase.instance.create(this);
    } else {
      await NoteDatabase.instance.update(this);
    }
  }

  /// 🔸 Hapus note dari database
  Future<void> delete() async {
    if (id != null) {
      await NoteDatabase.instance.delete(id!);
    }
  }
}
