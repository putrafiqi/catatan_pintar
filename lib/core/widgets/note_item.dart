import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:note_repository/note_repository.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NoteItem extends StatelessWidget {
  const NoteItem(
    this.data, {
    super.key,
    this.onTap,
    this.onNoteDeleted,
    this.dismissible = true,
  }) : assert(
         onNoteDeleted == null || dismissible,
         'onNoteDeleted can only be provided if dismissible is true',
       );

  final Note data;

  final Function(Note note)? onTap;

  final Function(Note deletedNote)? onNoteDeleted;

  final bool dismissible;

  @override
  Widget build(BuildContext context) {
    final textTheme = TextTheme.of(context);
    final colorScheme = ColorScheme.of(context);

    final listItem = ListTile(
      key: ValueKey('note_list_item_${data.id}'),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      title: Text(
        data.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: textTheme.titleMedium,
      ),
      subtitle: Text(
        _parseContent(data.content),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: textTheme.bodyMedium,
      ),
      onTap: onTap != null ? () => onTap?.call(data) : null,
    );

    if (!dismissible) {
      return listItem;
    }

    return Dismissible(
      key: ValueKey('note_list_item_dismissible_${data.id}'),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: colorScheme.error,
        ),
        child: Icon(LucideIcons.trash2, color: colorScheme.onError),
      ),
      onDismissed: (_) => onNoteDeleted?.call(data),
      direction: DismissDirection.endToStart,
      child: listItem,
    );
  }

  String _parseContent(String content) {
    final contentParsed = Document.fromJson(
      jsonDecode(content),
    ).toPlainText().trim();

    return contentParsed;
  }
}

class NoteItemLoader extends StatelessWidget {
  const NoteItemLoader({super.key}) : _isSliver = false;

  const NoteItemLoader.sliver({super.key}) : _isSliver = true;

  final bool _isSliver;

  @override
  Widget build(BuildContext context) {
    final content = Skeletonizer.zone(
      child: ListTile(
        title: Bone.text(
          words: 2,
        ),
        subtitle: Bone.multiText(lines: 2),
      ),
    );

    if (_isSliver) {
      return SliverToBoxAdapter(
        child: content,
      );
    }

    return content;
  }
}
