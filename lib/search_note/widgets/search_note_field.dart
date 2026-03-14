import 'package:flutter/material.dart';

class SearchNoteField extends StatelessWidget {
  const SearchNoteField({super.key, this.enabled = true});

  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final textTheme = TextTheme.of(context);

    return TextField(
      enabled: enabled,
      onTap: () {},
      decoration: InputDecoration(
        hintText: 'Cari Catatan',
        hintStyle: textTheme.labelLarge!.copyWith(color: Colors.grey),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        prefixIcon: const Icon(Icons.search),
      ),
    );
  }
}
