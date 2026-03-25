import 'package:catatan_pintar/save_folder/save_folder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:note_repository/note_repository.dart';

import '../bloc/folder_overview_bloc.dart';
import '../widgets/widgets.dart';

part 'folder_overview_page.g.dart';

@TypedGoRoute<FolderOverviewRoute>(path: '/folder')
final class FolderOverviewRoute extends GoRouteData with $FolderOverviewRoute {
  const FolderOverviewRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const FolderOverviewPage();
  }
}

class FolderOverviewPage extends StatelessWidget {
  const FolderOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FolderOverviewBloc(
        context.read<NoteRepository>(),
      )..add(const FolderOverviewSubscriptionRequested()),
      child: const _FolderOverviewView(),
    );
  }
}

class _FolderOverviewView extends StatelessWidget {
  const _FolderOverviewView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Folder'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: BlocBuilder<FolderOverviewBloc, FolderOverviewState>(
          builder: (context, state) {
            if (state.status == FolderOverviewStatus.loading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state.status == FolderOverviewStatus.success &&
                state.folders.isEmpty) {
              return Center(
                child: Image.asset(
                  'assets/images/empty_state.png',
                  width: 200,
                  opacity: const AlwaysStoppedAnimation(0.7),
                ),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: state.folders.length,
              itemBuilder: (context, index) {
                final folder = state.folders[index];
                return FolderListTile(
                  folder,
                  onDismissed: (_) => context.read<FolderOverviewBloc>().add(
                    FolderOverviewFolderDeleted(folder.id),
                  ),
                  onTap: () =>
                      SaveFolderDialog.show(context, initialFolder: folder),
                );
              },
              separatorBuilder: (_, _) => const Gap(8),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          SaveFolderDialog.show(
            context,
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
