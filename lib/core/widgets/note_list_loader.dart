import 'package:catatan_pintar/core/widgets/note_item.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class NoteListLoader extends StatelessWidget {
  const NoteListLoader({super.key, this.itemCount = 5}) : _isSliver = false;

  const NoteListLoader.sliver({super.key, this.itemCount = 5})
    : _isSliver = true;

  final bool _isSliver;

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    if (_isSliver) {
      return SliverList.separated(
        key: const ValueKey('note_list_loader_sliver'),
        itemBuilder: (context, index) => const NoteItemLoader(),
        separatorBuilder: (context, index) => const Gap(8),
        itemCount: itemCount,
      );
    }
    return ListView.separated(
      key: const ValueKey('note_list_loader'),
      itemBuilder: (context, index) => const NoteItemLoader(),
      separatorBuilder: (context, index) => const Gap(8),
      itemCount: itemCount,
    );
  }
}
