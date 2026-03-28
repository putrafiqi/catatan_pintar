import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'folder_item.dart';

class FolderListLoader extends StatelessWidget {
  const FolderListLoader({super.key, this.itemCount = 5}) : _isSliver = false;

  const FolderListLoader.sliver({super.key, this.itemCount = 5})
    : _isSliver = true;

  final bool _isSliver;

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    if (_isSliver) {
      return SliverList.separated(
        key: const ValueKey('folder_list_loader_sliver'),
        itemBuilder: (context, index) => const FolderItemLoader(),
        separatorBuilder: (context, index) => const Gap(8),
        itemCount: itemCount,
      );
    }
    return ListView.separated(
      key: const ValueKey('folder_list_loader'),
      itemBuilder: (context, index) => const FolderItemLoader(),
      separatorBuilder: (context, index) => const Gap(8),
      itemCount: itemCount,
    );
  }
}
