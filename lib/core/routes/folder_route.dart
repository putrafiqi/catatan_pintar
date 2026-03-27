import 'package:catatan_pintar/folder_overview/folder_overview.dart';
import 'package:catatan_pintar/save_folder/save_folder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:note_repository/note_repository.dart';

import '../l10n/l10n.dart';

part 'folder_route.g.dart';

@TypedGoRoute<FolderOverviewRoute>(
  path: '/folder',
  routes: [
    TypedGoRoute<SaveNewFolderRoute>(path: 'new'),
    TypedGoRoute<SaveExistingFolderRoute>(path: ':id'),
  ],
)
final class FolderOverviewRoute extends GoRouteData with $FolderOverviewRoute {
  const FolderOverviewRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const FolderOverviewPage();
  }
}

final class SaveNewFolderRoute extends GoRouteData with $SaveNewFolderRoute {
  const SaveNewFolderRoute();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return CustomTransitionPage(
      key: state.pageKey,
      opaque: false,
      barrierDismissible: true,
      barrierColor: Colors.black54,
      child: BlocProvider(
        create: (context) =>
            SaveFolderBloc(context.read<NoteRepository>())
              ..add(const SaveFolderInitialized()),
        child: BlocConsumer<SaveFolderBloc, SaveFolderState>(
          listenWhen: (previous, current) => previous.status != current.status,
          listener: (context, state) {
            if (state.status == SaveFolderStatus.initialFailure) {
              context.pop();
            } else if (state.status == SaveFolderStatus.failure) {
              final l10n = context.l10n;
              context.pop();
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text(
                      state.errorMessage ?? l10n.failureToSaveFolder,
                    ),
                  ),
                );
            } else if (state.status == SaveFolderStatus.success) {
              context.pop();
            }
          },
          buildWhen: (previous, current) =>
              previous.status != current.status &&
              current.status == SaveFolderStatus.initialSuccess,
          builder: (context, state) {
            if (state.status == SaveFolderStatus.initialSuccess) {
              return SaveFolderAlertDialog(
                onCancel: () => context.pop(),
                onNameChanged: (name) => context.read<SaveFolderBloc>().add(
                  SaveFolderNameChanged(name),
                ),
                onSave: () => context.read<SaveFolderBloc>().add(
                  const SaveFolderSubmitted(),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
      transitionsBuilder: (context, animation, secondaryAnimation, child) =>
          FadeTransition(
            opacity: CurveTween(curve: Curves.easeInOut).animate(animation),
            child: ScaleTransition(
              scale: CurveTween(curve: Curves.easeOutBack).animate(animation),
              child: child,
            ),
          ),
    );
  }
}

final class SaveExistingFolderRoute extends GoRouteData
    with $SaveExistingFolderRoute {
  const SaveExistingFolderRoute({required this.id});

  final int id;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return CustomTransitionPage(
      key: state.pageKey,
      opaque: false,
      barrierDismissible: true,
      barrierColor: Colors.black54,
      child: BlocProvider(
        create: (context) =>
            SaveFolderBloc(context.read<NoteRepository>())..add(
              SaveFolderInitialized(id: id),
            ),
        child: BlocConsumer<SaveFolderBloc, SaveFolderState>(
          listenWhen: (previous, current) => previous.status != current.status,
          listener: (context, state) {
            if (state.status == SaveFolderStatus.initialFailure) {
              context.pop();
            } else if (state.status == SaveFolderStatus.failure) {
              final l10n = context.l10n;
              context.pop();
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text(
                      state.errorMessage ?? l10n.failureToSaveFolder,
                    ),
                  ),
                );
            } else if (state.status == SaveFolderStatus.success) {
              context.pop();
            }
          },
          buildWhen: (previous, current) =>
              previous.status != current.status &&
              current.status == SaveFolderStatus.initialSuccess,
          builder: (context, state) {
            if (state.status == SaveFolderStatus.initialSuccess) {
              return SaveFolderAlertDialog(
                initialName: context.read<SaveFolderBloc>().state.name,
                onCancel: () => context.pop(),
                onNameChanged: (name) => context.read<SaveFolderBloc>().add(
                  SaveFolderNameChanged(name),
                ),
                onSave: () => context.read<SaveFolderBloc>().add(
                  const SaveFolderSubmitted(),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
      transitionsBuilder: (context, animation, secondaryAnimation, child) =>
          FadeTransition(
            opacity: CurveTween(curve: Curves.easeInOut).animate(animation),
            child: ScaleTransition(
              scale: CurveTween(curve: Curves.easeOutBack).animate(animation),
              child: child,
            ),
          ),
    );
  }
}
