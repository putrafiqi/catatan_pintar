final class AppRoute {
  const AppRoute._();

  static const home = _Path('/', 'home');
  static const newNote = _Path('/note/new', 'note-new');
}

final class _Path {
  const _Path(this.path, this.name);

  final String path;
  final String name;
}
