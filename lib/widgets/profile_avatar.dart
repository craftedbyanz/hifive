import 'package:flutter/cupertino.dart';

import '../core/design/design.dart';
import 'garden/garden_art.dart';

/// The learner's picture: a garden plant on a soft disc, or the plain
/// silhouette when [species] is empty. [size] is the disc's diameter.
class ProfileAvatar extends StatelessWidget {
  final String species;
  final double size;
  const ProfileAvatar({super.key, required this.species, required this.size});

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: species.isEmpty ? Palette.profileDisc : Palette.avatarSky,
    ),
    child: species.isEmpty
        ? Icon(
            CupertinoIcons.person_fill,
            size: size * .62,
            color: Palette.profileMuted,
          )
        : Transform.translate(
            // The plant's foot sits low in its box; this centres the crown.
            offset: Offset(0, size * .04),
            child: TreeArt(
              species: species,
              size: size * .96,
              island: false,
              animate: false,
            ),
          ),
  );
}
