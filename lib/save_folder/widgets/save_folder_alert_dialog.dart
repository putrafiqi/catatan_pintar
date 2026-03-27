import 'package:catatan_pintar/core/core.dart';
import 'package:flutter/material.dart';

class SaveFolderAlertDialog extends StatelessWidget {
  const SaveFolderAlertDialog({
    super.key,
    this.onSave,
    this.onCancel,
    this.initialName = '',
    this.onNameChanged,
  });

  final VoidCallback? onSave;
  final VoidCallback? onCancel;
  final String initialName;
  final Function(String)? onNameChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog.adaptive(
      title: Text(l10n.titleSaveFolder),
      content: _NameTextFormField(
        initialValue: initialName,
        onChanged: onNameChanged,
      ),
      actions: [
        TextButton(
          onPressed: onCancel,
          child: Text(l10n.cancel),
        ),
        TextButton(
          onPressed: onSave,
          child: Text(l10n.save),
        ),
      ],
    );
  }
}

class _NameTextFormField extends StatelessWidget {
  const _NameTextFormField({
    required this.initialValue,
    this.onChanged,
  });

  final String initialValue;
  final Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return TextFormField(
      initialValue: initialValue,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: l10n.nameHint,
      ),
    );
  }
}
