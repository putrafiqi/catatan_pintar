import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:note_repository/note_repository.dart';
import 'package:skeletonizer/skeletonizer.dart';

class FolderItem extends StatelessWidget {
  const FolderItem(
    this.data, {
    super.key,
    this.onTap,
    this.onFolderDeleted,
    this.dismissible = true,
  }) : assert(
         onFolderDeleted == null || dismissible,
         'dismissible must be true when onFolderDeleted is provided',
       );

  final Folder data;

  final Function(Folder folder)? onTap;

  final Function(Folder deletedFolder)? onFolderDeleted;

  final bool dismissible;

  @override
  Widget build(BuildContext context) {
    final textTheme = TextTheme.of(context);
    final colorScheme = ColorScheme.of(context);

    final listItem = ListTile(
      key: ValueKey('folder_item_${data.id}'),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      title: Text(
        data.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: textTheme.titleMedium,
      ),
      onTap: onTap != null ? () => onTap?.call(data) : null,
    );

    if (!dismissible) {
      return listItem;
    }

    return Dismissible(
      key: ValueKey('folder_item_dismissible_${data.id}'),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: colorScheme.error,
        ),
        child: Icon(LucideIcons.trash2, color: colorScheme.onError),
      ),
      onDismissed: (_) => onFolderDeleted?.call(data),
      direction: DismissDirection.endToStart,
      child: listItem,
    );
  }
}

class FolderItemLoader extends StatelessWidget {
  const FolderItemLoader({super.key}) : _isSliver = false;

  const FolderItemLoader.sliver({super.key}) : _isSliver = true;

  final bool _isSliver;

  @override
  Widget build(BuildContext context) {
    final content = Skeletonizer.zone(
      child: ListTile(
        title: Bone.text(
          words: 2,
        ),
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
