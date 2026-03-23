import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:note_repository/note_repository.dart';

class NoteListTile extends StatelessWidget {
  const NoteListTile(
    this.data, {
    super.key,
    this.onTap,
    this.onDismissed,
    this.isDismissible = true,
  });

  final Note data;

  final VoidCallback? onTap;

  final Function(DismissDirection)? onDismissed;

  final bool isDismissible;

  @override
  Widget build(BuildContext context) {
    final textTheme = TextTheme.of(context);
    return Dismissible(
      key: ValueKey(data.id),
      onDismissed: onDismissed,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.red,
        ),
        child: const Icon(LucideIcons.trash2, color: Colors.white),
      ),
      direction: isDismissible
          ? DismissDirection.endToStart
          : DismissDirection.none,
      child: ListTile(
        title: Text(
          data.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: textTheme.titleMedium,
        ),
        subtitle: Text(
          Document.fromJson(
            jsonDecode(data.content),
          ).toPlainText().trim(),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: textTheme.bodyMedium,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: Colors.grey.shade300),
        ),
        onTap: onTap,
      ),
    );
  }
}
