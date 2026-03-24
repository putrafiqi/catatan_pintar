import 'package:catatan_pintar/core/core.dart';
import 'package:catatan_pintar/folder_overview/folder_overview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../bloc/note_overview_bloc.dart';

class ListFolderChip extends StatelessWidget {
  const ListFolderChip({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<NoteOverviewBloc, NoteOverviewState>(
      builder: (context, state) {
        return ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.only(left: 16),
          itemBuilder: (context, index) {
            if (index == 0) {
              return ChoiceChip(
                label: Text(l10n.allFolders),
                selected: state.selectedFolderId <= 0 ? true : false,
                onSelected: (value) => context.read<NoteOverviewBloc>().add(
                  NoteOverviewFolderSelected(0),
                ),
              );
            }
            if (index == (state.folders.length + 1)) {
              return IconButton(
                onPressed: () {
                  Navigator.push(context, FolderOverviewPage.route());
                },
                icon: const Icon(LucideIcons.folderPlus),
              );
            }

            final folder = state.folders[index - 1];

            return ChoiceChip(
              label: Text(folder.name),
              selected: state.selectedFolderId == folder.id ? true : false,
              onSelected: (value) => context.read<NoteOverviewBloc>().add(
                NoteOverviewFolderSelected(folder.id),
              ),
            );
          },
          itemCount: state.folders.length + 2,
          separatorBuilder: (context, index) => const SizedBox(width: 8),
        );
      },
    );
  }
}
