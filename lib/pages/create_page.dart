import 'package:flutter/material.dart';
import '../models/note.dart';

class CreatePage extends StatefulWidget {
  final Note? note;

  CreatePage({this.note});

  @override
  State<CreatePage> createState() => _CreatePageState();
}

class _CreatePageState extends State<CreatePage> {
  final _title = TextEditingController();
  final _content = TextEditingController();
  String _color = '#FFE082';

  @override
  void initState() {
    super.initState();

    if (widget.note != null) {
      _title.text = widget.note!.titre;
      _content.text = widget.note!.contenu;
      _color = widget.note!.couleur;
    }
  }

  void _save() {
    if (_title.text.isEmpty) return;

    final note = Note(
      id: widget.note?.id ?? DateTime.now().toString(),
      titre: _title.text,
      contenu: _content.text,
      couleur: _color,
      dateCreation: widget.note?.dateCreation ?? DateTime.now(),
      dateModification: DateTime.now(),
    );

    Navigator.pop(context, note);
  }

  Widget _colorItem(String c) {
    final isSelected = _color == c;

    return GestureDetector(
      onTap: () => setState(() => _color = c),
      child: Container(
        margin: EdgeInsets.all(6),
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Color(int.parse(c.replaceFirst('#', '0xff'))),
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? Colors.black : Colors.transparent,
            width: 3,
          ),
        ),
        child: isSelected
            ? Icon(Icons.check, color: Colors.white)
            : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.note != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? "Modifier" : "Créer"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _title,
              decoration: InputDecoration(labelText: "Titre"),
            ),
            TextField(
              controller: _content,
              maxLines: 5,
              decoration: InputDecoration(labelText: "Contenu"),
            ),
            SizedBox(height: 10),
            Wrap(
              children: [
                _colorItem('#FFE082'),
                _colorItem('#FF8A80'),
                _colorItem('#80D8FF'),
                _colorItem('#A7FFEB'),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _save,
              child: Text("Sauvegarder"),
            )
          ],
        ),
      ),
    );
  }
}