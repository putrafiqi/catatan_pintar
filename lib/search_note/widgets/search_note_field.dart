import 'package:catatan_pintar/core/core.dart';
import 'package:flutter/material.dart';

class SearchNoteField extends StatelessWidget {
  const SearchNoteField({
    super.key,
    this.enabled = false,
    this.onTap,
    this.onChanged,
    this.initialValue,
    this.prefixIcon,
    this.suffixIcon,
  });

  final String? initialValue;

  final bool enabled;

  final VoidCallback? onTap;

  final Function(String)? onChanged;

  final Widget? prefixIcon;

  final Widget? suffixIcon;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return InkWell(
      onTap: enabled ? null : onTap,
      child: TextFormField(
        enabled: enabled,
        initialValue: initialValue,
        autofocus: true,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: l10n.searchNoteHint,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          prefixIcon: prefixIcon ?? const Icon(Icons.search),
          suffixIcon: suffixIcon,
          filled: false,
        ),
        onTapOutside: (event) => FocusScope.of(context).unfocus(),
        textInputAction: TextInputAction.search,
      ),
    );
  }
}
