import 'package:catatan_pintar/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../bloc/note_overview_bloc.dart';

class FolderChipListView extends StatelessWidget {
  const FolderChipListView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<NoteOverviewBloc, NoteOverviewState>(
      builder: (context, state) {
        return ListView.separated(
          key: const Key('folder_chip_list_view'),
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.only(left: 16),
          itemCount: state.folders.length + 2,
          itemBuilder: (context, index) {
            final selectedFolderId = state.selectedFolderId;

            if (index == 0) {
              return ChoiceChip(
                key: const Key('all_folders_chip'),
                label: Text(l10n.allFolders),
                selected: selectedFolderId <= 0,
                onSelected: (value) => context.read<NoteOverviewBloc>().add(
                  const NoteOverviewFolderSelected(0),
                ),
              );
            }

            if (index == (state.folders.length + 1)) {
              return IconButton(
                key: const Key('add_folder_button'),
                onPressed: () {
                  const FolderOverviewRoute().push(context);
                },
                icon: const Icon(LucideIcons.folderPlus),
              );
            }

            final folder = state.folders[index - 1];

            return ChoiceChip(
              key: ValueKey(folder.id),
              label: Text(folder.name),
              selected: selectedFolderId == folder.id,
              onSelected: (value) => context.read<NoteOverviewBloc>().add(
                NoteOverviewFolderSelected(folder.id),
              ),
            );
          },
          separatorBuilder: (_, _) => const Gap(8),
        );
      },
    );
  }
}
