import 'package:flutter/material.dart';
import 'update_note.dart';
import 'note.dart';

class DetailScreen extends StatelessWidget {
  final Note note;
  final Function(Note) onUpdate;
  final Function() onDelete;

  const DetailScreen({
    super.key,
    required this.note,
    required this.onUpdate,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ... AppBar dan konten seperti sebelumnya ...
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Image.asset(note.imagePath, width: 200)),
            const SizedBox(height: 20),
            Text(note.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text('Selasa, ${note.date.day} Mei ${note.date.year}', style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),
            Text(note.content, style: const TextStyle(fontSize: 16, height: 1.5)),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      final updatedNote = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => UpdateNoteScreen(
                            note: note,
                            imagePath: note.imagePath,
                          ),
                        ),
                      );

                      if (updatedNote != null && updatedNote is Note) {
                        onUpdate(updatedNote);
                        Navigator.pop(context); // kembali ke home setelah update
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      minimumSize: const Size.fromHeight(56), // lebih besar
                    ),
                    child: const Text('Update', style: TextStyle(fontSize: 16)),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      onDelete();
                      Navigator.pop(context); // kembali ke home setelah delete
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      minimumSize: const Size.fromHeight(56), // lebih besar
                    ),
                    child: const Text('Delete', style: TextStyle(fontSize: 16)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
