import 'package:catatan_pintar/search_note/search_note.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../widgets/widgets.dart';

class NoteOverviewPage extends StatelessWidget {
  const NoteOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _NoteOverviewView();
  }
}

class _NoteOverviewView extends StatelessWidget {
  const _NoteOverviewView();

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          forceMaterialTransparency: true,
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(LucideIcons.settings),
            ),
          ],
        ),

        const SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverToBoxAdapter(
            child: SearchNoteField(enabled: false),
          ),
        ),

        const SliverGap(16),

        const SliverToBoxAdapter(
          child: SizedBox(
            height: 48,
            child: ListFolderChip(),
          ),
        ),

        const SliverGap(16),

        const SliverPadding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            bottom: kBottomNavigationBarHeight + 32,
          ),
          sliver: SliverListNote(),
        ),
      ],
    );
  }
}
