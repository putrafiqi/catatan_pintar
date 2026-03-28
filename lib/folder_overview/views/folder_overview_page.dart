import 'package:catatan_pintar/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:note_repository/note_repository.dart';

import '../bloc/folder_overview_bloc.dart';
import 'folder_sliver_list_view.dart';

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
      extendBody: true,
      extendBodyBehindAppBar: true,
      body: SafeArea(
        child: CustomScrollView(
          slivers: const [
            SliverAppBar(
              title: Text('Folder'),
              centerTitle: true,
            ),

            SliverGap(8),

            SliverPadding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                bottom: kBottomNavigationBarHeight + 16,
              ),
              sliver: FolderSliverListView(),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          SaveNewFolderRoute().push(context);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
