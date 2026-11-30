import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/design/design.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import '../community/community.dart';
import '../flashcards/flashcards.dart';

/// A deck a teacher set that the learner hasn't opened yet: the class, the
/// deck, its due date and size. A tap opens the class, which counts as
/// seen. Nothing shows without one.
class HomeAssignmentCard extends StatelessWidget {
  const HomeAssignmentCard({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    final news = state.newAssignments;
    if (news.isEmpty) return const SizedBox.shrink();
    final (:circle, :assignment) = news.first;
    final due = DateTime.tryParse(assignment.due);
    final more = news.length - 1;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: PressFade(
        key: const ValueKey('home-assignment'),
        onTap: () => go<void>(
          context,
          CircleScreen(
            circle: circle,
            onOpenDeck: (c, deck) => go<void>(c, DeckScreen(deck: deck)),
          ),
        ),
        child: Semantics(
          button: true,
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              boxShadow: D.shadow,
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: D.blue.withValues(alpha: .12),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    CupertinoIcons.book_fill,
                    size: 21,
                    color: D.blue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.homeAssignmentFrom(circle.name).toUpperCase(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: CapsLabel.style.copyWith(color: D.blue),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        assignment.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: D.text(16, weight: FontWeight.w800),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        [
                          t.homeAssignmentDue(
                            due == null
                                ? assignment.due
                                : DateFormat.MMMd(t.localeName).format(due),
                            assignment.total,
                          ),
                          if (more > 0) t.homeAssignmentMore(more),
                        ].join(' · '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: D.text(12.5, color: D.secondary),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  CupertinoIcons.chevron_right,
                  size: 16,
                  color: D.muted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
