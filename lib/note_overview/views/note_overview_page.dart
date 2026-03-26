import 'package:catatan_pintar/save_note/save_note.dart';
import 'package:catatan_pintar/search_note/search_note.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:note_repository/note_repository.dart';

import '../bloc/note_overview_bloc.dart';
import '../widgets/widgets.dart';

part 'note_overview_page.g.dart';

@TypedGoRoute<NoteOverviewRoute>(path: '/')
final class NoteOverviewRoute extends GoRouteData with $NoteOverviewRoute {
  const NoteOverviewRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const NoteOverviewPage();
  }
}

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
    return Scaffold(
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
                child: SearchNoteField(
                  onTap: () {
                    const SearchNoteRoute().push(context);
                  },
                ),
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
        ),
      ),
      extendBody: true,
      extendBodyBehindAppBar: true,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final folderId = context
              .read<NoteOverviewBloc>()
              .state
              .selectedFolderId;
          SaveNewNoteRoute(
            folderId: folderId <= 0 ? null : folderId,
          ).push(context);
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
