import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/note_service.dart';
import '../models/note.dart';
import 'create_page.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  Color _color(String hex) =>
      Color(int.parse(hex.replaceFirst('#', '0xff')));

  String _date(DateTime d) =>
      "${d.day}/${d.month}/${d.year}";

  @override
  Widget build(BuildContext context) {
    final notes = context.watch<NoteService>().notes;

    return Scaffold(
      appBar: AppBar(
        title: Text("Mes Notes"),
        centerTitle: true,
      ),
      body: notes.isEmpty
          ? Center(child: Text("Aucune note"))
          : ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];

                return Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 6,
                          color: Colors.black12,
                          offset: Offset(0, 3),
                        )
                      ],
                    ),
                    child: ListTile(
                      contentPadding: EdgeInsets.all(12),
                      leading: Container(
                        width: 6,
                        decoration: BoxDecoration(
                          color: _color(note.couleur),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      title: Text(
                        note.titre,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        note.contenu.length > 40
                            ? "${note.contenu.substring(0, 40)}..."
                            : note.contenu,
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailPage(note: note),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          final note = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => CreatePage()),
          );

          if (note != null) {
            context.read<NoteService>().addNote(note);
          }
        },
      ),
    );
  }
}