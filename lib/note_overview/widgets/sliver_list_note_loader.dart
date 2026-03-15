import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SliverListNoteLoader extends StatelessWidget {
  const SliverListNoteLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer.sliver(
      enabled: true,
      child: SliverList.separated(
        itemBuilder: (context, index) {
          return Skeletonizer.zone(
            child: ListTile(
              title: Bone.text(
                words: 2,
              ),
              subtitle: Bone.multiText(lines: 2),
            ),
          );
        },
        itemCount: 5,
        separatorBuilder: (context, index) => const SizedBox(height: 8),
      ),
    );
  }
}
