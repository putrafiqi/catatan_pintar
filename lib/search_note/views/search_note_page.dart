import 'package:catatan_pintar/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:note_repository/note_repository.dart';

import '../bloc/search_note_bloc.dart';

class SearchNotePage extends StatelessWidget {
  const SearchNotePage({super.key, String? query}) : _query = query;

  final String? _query;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          SearchNoteBloc(context.read<NoteRepository>(), query: _query)
            ..add(const SearchNoteSubscriptionRequested()),
      child: const _SearchNoteView(),
    );
  }
}

class _SearchNoteView extends StatelessWidget {
  const _SearchNoteView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const _SearchNoteField(),
      ),
      body: SafeArea(
        child: BlocBuilder<SearchNoteBloc, SearchNoteState>(
          builder: (context, state) {
            if (state.status == SearchNoteStatus.loading) {
              return const NoteListLoader();
            }

            if (state.notes.isEmpty) {
              return const Center(child: EmptyStateView());
            }
            return ListView.separated(
              padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
              itemCount: state.notes.length,
              separatorBuilder: (context, index) => const Gap(8),
              itemBuilder: (context, index) => NoteItem(
                state.notes[index],
                onTap: (note) {
                  SaveExistingNoteRoute(
                    id: note.id,
                  ).pushReplacement(context);
                },
                dismissible: false,
              ),
            );
          },
        ),
      ),
    );
  }
}

class _SearchNoteField extends StatefulWidget {
  const _SearchNoteField();

  @override
  State<_SearchNoteField> createState() => _SearchNoteFieldState();
}

class _SearchNoteFieldState extends State<_SearchNoteField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    final query = context.read<SearchNoteBloc>().state.query;
    _controller = TextEditingController(text: query);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = ColorScheme.of(context);

    return TextField(
      key: Key('search_note_field'),
      autofocus: true,
      controller: _controller,
      onChanged: (value) {
        context.read<SearchNoteBloc>().add(
          SearchNoteQueryChanged(value),
        );
      },
      decoration: InputDecoration(
        filled: false,
        hintText: l10n.searchNoteHint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        prefixIcon: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: const Icon(LucideIcons.arrowLeft),
        ),
        suffixIcon: IconButton(
          onPressed: () {
            context.read<SearchNoteBloc>().add(
              const SearchNoteQueryChanged(''),
            );
            _controller.clear();
          },
          icon: const Icon(LucideIcons.x),
        ),
      ),
    );
  }
}
