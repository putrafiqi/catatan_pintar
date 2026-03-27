import 'package:catatan_pintar/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:note_repository/note_repository.dart';

import '../bloc/note_overview_bloc.dart';
import 'folder_chip_list_view.dart';
import 'note_sliver_list_view.dart';

class NoteOverviewPage extends StatelessWidget {
  const NoteOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          NoteOverviewBloc(context.read<NoteRepository>())
            ..add(const NoteOverviewSubscriptionRequested()),
      child: const _NoteOverviewView(),
    );
  }
}

class _NoteOverviewView extends StatelessWidget {
  const _NoteOverviewView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = ColorScheme.of(context);

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      body: SafeArea(
        child: CustomScrollView(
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

            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverToBoxAdapter(
                child: InkWell(
                  onTap: () {
                    const SearchNoteRoute().push(context);
                  },
                  child: TextField(
                    enabled: false,
                    decoration: InputDecoration(
                      hintText: l10n.searchNoteHint,
                      prefixIcon: const Icon(LucideIcons.search),
                      filled: false,
                      disabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: colorScheme.outlineVariant,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SliverGap(16),

            const SliverToBoxAdapter(
              child: SizedBox(
                height: 48,
                child: FolderChipListView(),
              ),
            ),

            const SliverGap(16),

            const SliverPadding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                bottom: kBottomNavigationBarHeight + 32,
              ),
              sliver: NoteSliverListView(),
            ),
          ],
        ),
      ),
      floatingActionButton: const _FloatingActionButton(),
    );
  }
}

class _FloatingActionButton extends StatelessWidget {
  const _FloatingActionButton();

  @override
  Widget build(BuildContext context) {
    final selectedFolderId = context.select(
      (NoteOverviewBloc bloc) => bloc.state.selectedFolderId,
    );
    return FloatingActionButton(
      key: const ValueKey('note_overview_floating_action_button'),
      onPressed: () {
        SaveNewNoteRoute(
          folderId: selectedFolderId <= 0 ? null : selectedFolderId,
        ).push(context);
      },
      child: const Icon(Icons.add),
    );
  }
}
