import 'package:flutter/material.dart';

class EmptyStateView extends StatelessWidget {
  const EmptyStateView({
    super.key,
    this.imagePath = 'assets/images/empty_state.png',
    this.title,
    this.subtitle,
    this.padding = const EdgeInsets.all(8.0),
  }) : _isSliver = false;

  const EmptyStateView.sliver({
    super.key,
    this.imagePath = 'assets/images/empty_state.png',
    this.title,
    this.subtitle,
    this.padding = const EdgeInsets.all(8.0),
  }) : _isSliver = true;

  final String imagePath;

  final Widget? title;

  final Widget? subtitle;

  final bool _isSliver;

  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final content = Padding(
      padding: padding,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 16,
        children: [
          Image.asset(
            imagePath,
            width: 200,
            opacity: const AlwaysStoppedAnimation(0.7),
          ),
          ?title,
          ?subtitle,
        ],
      ),
    );

    if (_isSliver) {
      return SliverToBoxAdapter(
        child: content,
      );
    }

    return content;
  }
}
