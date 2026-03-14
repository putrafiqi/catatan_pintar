import 'package:catatan_pintar/save_folder/save_folder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_api/note_api.dart';
import 'package:note_repository/note_repository.dart';

import '../bloc/folder_overview_bloc.dart';

class FolderOverviewPage extends StatelessWidget {
  const FolderOverviewPage({super.key});

  static Route<void> route() {
    return MaterialPageRoute<void>(builder: (_) => const FolderOverviewPage());
  }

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
            } else if (state.status == FolderOverviewStatus.failure) {
              return const Center(child: Text('Failed to load folders'));
            } else if (state.status == FolderOverviewStatus.success &&
                state.folders.isEmpty) {
              return const Center(child: Text('No folders found'));
            }
            return ListView.builder(
              itemCount: state.folders.length,
              itemBuilder: (context, index) {
                final folder = state.folders[index];
                return ListTile(
                  title: Text(folder.title),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      context.read<FolderOverviewBloc>().add(
                        FolderOverviewFolderDeleted(folder.id!),
                      );
                    },
                  ),
                  onTap: () {
                    SaveFolderDialog.show(
                      context,
                      initialFolder: folder,
                    );
                  },
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          SaveFolderDialog.show(
            context,
            initialFolder: Folder.empty,
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
