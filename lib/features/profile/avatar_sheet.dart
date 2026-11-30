import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../domain/garden/garden.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import '../garden/garden.dart';

/// Chooses the profile picture among the garden's plants: those the garden
/// has unlocked, or the plain silhouette. Locked plants show what they will
/// be, dimmed, and say where to get them.
class AvatarSheet extends StatelessWidget {
  const AvatarSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    final stats = state.gardenStats;
    final open = [
      for (final s in species)
        if (stats.unlocks(s)) s,
    ];
    final locked = [
      for (final s in species)
        if (!stats.unlocks(s)) s,
    ];
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        14,
        20,
        MediaQuery.paddingOf(context).bottom + 20,
      ),
      child: Column(
        key: const ValueKey('avatar-sheet'),
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(t.avatarTitle, style: D.text(20, weight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(t.avatarBody, style: D.text(13.5, color: D.secondary)),
          const SizedBox(height: 16),
          Flexible(
            child: GridView.count(
              crossAxisCount: 4,
              shrinkWrap: true,
              mainAxisSpacing: 12,
              crossAxisSpacing: 10,
              childAspectRatio: .68,
              children: [
                _Tile(
                  id: '',
                  name: t.avatarNone,
                  selected: state.avatar.isEmpty,
                  locked: false,
                ),
                for (final s in open)
                  _Tile(
                    id: s.id,
                    name: speciesName(t, s.id),
                    selected: state.avatar == s.id,
                    locked: false,
                  ),
                for (final s in locked)
                  _Tile(
                    id: s.id,
                    name: speciesName(t, s.id),
                    selected: false,
                    locked: true,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  final String id, name;
  final bool selected, locked;
  const _Tile({
    required this.id,
    required this.name,
    required this.selected,
    required this.locked,
  });

  @override
  Widget build(BuildContext context) {
    final state = AppScope.read(context);
    return PressFade(
      key: ValueKey('avatar-${id.isEmpty ? 'none' : id}'),
      onTap: () {
        if (locked) {
          state.feedback.impact();
          toast(context, context.t.avatarLocked);
          return;
        }
        state.feedback.tap();
        state.setAvatar(id);
        Navigator.pop(context);
      },
      child: Column(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? D.green : Colors.transparent,
                width: 2.5,
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Opacity(
                  opacity: locked ? .35 : 1,
                  child: ProfileAvatar(species: id, size: 62),
                ),
                if (locked)
                  const Icon(
                    CupertinoIcons.lock_fill,
                    size: 18,
                    color: D.secondary,
                  ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: D.text(
              11.5,
              weight: selected ? FontWeight.w700 : FontWeight.w500,
              color: locked ? D.muted : D.ink,
            ),
          ),
        ],
      ),
    );
  }
}
