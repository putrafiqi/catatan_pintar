import 'package:catatan_pintar/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

import '../bloc/folder_overview_bloc.dart';

class FolderSliverListView extends StatelessWidget {
  const FolderSliverListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FolderOverviewBloc, FolderOverviewState>(
      builder: (context, state) {
        if (state.status == FolderOverviewStatus.loading) {
          return const FolderItemLoader.sliver();
        }

        if (state.folders.isEmpty) {
          return const EmptyStateView.sliver();
        }

        final folders = state.folders;

        return SliverList.separated(
          key: const ValueKey('folder_sliver_list'),
          itemCount: folders.length,
          itemBuilder: (context, index) => FolderItem(
            folders[index],
            onTap: (folder) =>
                SaveExistingFolderRoute(id: folder.id).push(context),
            onFolderDeleted: (deletedFolder) => context
                .read<FolderOverviewBloc>()
                .add(FolderOverviewFolderDeleted(deletedFolder.id)),
          ),
          separatorBuilder: (_, _) => const Gap(8),
        );
      },
    );
  }
}
