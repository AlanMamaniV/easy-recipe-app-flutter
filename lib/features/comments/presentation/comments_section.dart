import 'package:flutter/material.dart';

import '../domain/recipe_comment.dart';

/// Widget simple de comentarios y calificación para el detalle de receta.
class CommentsSection extends StatefulWidget {
  /// Crea la sección de comentarios.
  const CommentsSection({
    super.key,
    required this.comments,
    required this.onSubmit,
  });

  /// Lista de comentarios actuales.
  final List<RecipeComment> comments;

  /// Callback para enviar un nuevo comentario con su calificación.
  final Future<void> Function(String comment, int rating) onSubmit;

  @override
  State<CommentsSection> createState() => _CommentsSectionState();
}

class _CommentsSectionState extends State<CommentsSection> {
  final _controller = TextEditingController();
  int _rating = 5;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    await widget.onSubmit(text, _rating);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        Text(
          'Comentarios (${widget.comments.length})',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        Row(
          children: List.generate(5, (i) {
            final star = i + 1;
            return IconButton(
              onPressed: () => setState(() => _rating = star),
              icon: Icon(star <= _rating ? Icons.star : Icons.star_border),
            );
          }),
        ),
        Row(
          spacing: 8,
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  hintText: 'Escribe un comentario...',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            IconButton.filled(
              onPressed: _send,
              icon: const Icon(Icons.send),
            ),
          ],
        ),
        if (widget.comments.isEmpty)
          const Text('Aún no hay comentarios.')
        else
          ...widget.comments.map(
            (c) => ListTile(
              leading: CircleAvatar(child: Text('${c.rating}★')),
              title: Text(c.authorName ?? 'Usuario'),
              subtitle: Text(c.comment),
            ),
          ),
      ],
    );
  }
}
