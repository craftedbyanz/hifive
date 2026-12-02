part of 'leaderboard_screen.dart';

/// A row of pill tabs, the chosen one white on grey.
class _Tabs<T extends Enum> extends StatelessWidget {
  final String keyPrefix;
  final List<T> values;
  final T selected;
  final List<String> labels;
  final List<IconData>? icons;
  final ValueChanged<T> onPick;
  final bool small;
  const _Tabs({
    super.key,
    required this.keyPrefix,
    required this.values,
    required this.selected,
    required this.labels,
    required this.onPick,
    this.icons,
    this.small = false,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(3),
    decoration: BoxDecoration(
      color: D.line,
      borderRadius: BorderRadius.circular(99),
    ),
    child: Row(
      children: [
        for (final v in values)
          Expanded(
            child: PressFade(
              key: ValueKey('$keyPrefix-${v.name}'),
              onTap: () => onPick(v),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.symmetric(vertical: small ? 6 : 9),
                decoration: BoxDecoration(
                  color: v == selected ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (icons case final icons?) ...[
                      Icon(
                        icons[v.index],
                        size: 15,
                        color: v == selected ? D.green : D.secondary,
                      ),
                      const SizedBox(width: 6),
                    ],
                    Text(
                      labels[v.index],
                      style: D.text(
                        small ? 12.5 : 14,
                        weight: FontWeight.w700,
                        color: v == selected ? D.ink : D.secondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

/// A message in place of the board, with an optional [action].
class _Note extends StatelessWidget {
  final IconData icon;
  final String text;
  final Widget? action;
  const _Note({super.key, required this.icon, required this.text, this.action});

  @override
  Widget build(BuildContext context) => Surface(
    radius: 22,
    padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
    child: Column(
      children: [
        Icon(icon, size: 34, color: D.muted),
        const SizedBox(height: 10),
        Text(
          text,
          textAlign: TextAlign.center,
          style: D.text(14, color: D.secondary, height: 1.45),
        ),
        if (action case final a?) ...[const SizedBox(height: 14), a],
      ],
    ),
  );
}

/// "Hiện tên bạn trên bảng xếp hạng": joining the app-wide boards.
class _JoinCard extends StatelessWidget {
  final bool named, busy;
  final VoidCallback onJoin;
  const _JoinCard({
    required this.named,
    required this.busy,
    required this.onJoin,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return Container(
      key: const ValueKey('leader-join-card'),
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Palette.podiumGold, Palette.podiumBronze],
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                CupertinoIcons.rosette,
                color: Palette.medalRibbon,
                size: 22,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  t.leaderJoinTitle,
                  style: D.text(15.5, weight: FontWeight.w800),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            named ? t.leaderJoinBody : t.leaderNeedName,
            style: D.text(13, color: D.ink, height: 1.4),
          ),
          const SizedBox(height: 12),
          ActionButton(
            t.leaderJoin,
            key: const ValueKey('leader-join'),
            onTap: named && !busy ? onJoin : null,
          ),
        ],
      ),
    );
  }
}

/// The learner's own place, when the board's list doesn't show it.
class _MeBar extends StatelessWidget {
  final int? rank;
  final String value;
  const _MeBar({required this.rank, required this.value});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    return Container(
      key: const ValueKey('leader-me'),
      padding: const EdgeInsets.fromLTRB(14, 12, 16, 12),
      decoration: BoxDecoration(
        color: Palette.leaderMe,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: D.green.withValues(alpha: .35)),
      ),
      child: Row(
        children: [
          ProfileAvatar(species: state.avatar, size: 36),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.leaderYou, style: D.text(15, weight: FontWeight.w700)),
                Text(
                  rank == null ? t.leaderNotRanked : t.leaderRank(rank!),
                  style: D.text(12.5, color: D.secondary),
                ),
              ],
            ),
          ),
          Text(value, style: D.text(15, weight: FontWeight.w800)),
        ],
      ),
    );
  }
}

/// A loaded board: the podium, the places after it, and the learner's own
/// place when it isn't among them. The podium rises and the rows slide in
/// one after another.
class _BoardView extends StatefulWidget {
  final Leaderboard board;
  final String Function(int value) time;
  final Widget? join;
  const _BoardView({required this.board, required this.time, this.join});

  @override
  State<_BoardView> createState() => _BoardViewState();
}

class _BoardViewState extends State<_BoardView>
    with SingleTickerProviderStateMixin {
  late final _intro = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _intro.value = 1;
    } else if (!_intro.isAnimating && _intro.value == 0) {
      _intro.forward();
    }
  }

  @override
  void dispose() {
    _intro.dispose();
    super.dispose();
  }

  Animation<double> _part(
    double from,
    double to, [
    Curve curve = Curves.easeOutCubic,
  ]) => CurvedAnimation(
    parent: _intro,
    curve: Interval(from, to, curve: curve),
  );

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final b = widget.board;
    final top = b.entries.where((e) => e.rank <= 3).take(3).toList();
    final rest = b.entries.skip(top.length).toList();
    final shown = b.entries.any((e) => e.me);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.join case final j?) ...[j, const SizedBox(height: 16)],
        if (b.entries.isEmpty)
          _Note(
            key: const ValueKey('leader-empty'),
            icon: CupertinoIcons.rosette,
            text: t.leaderEmpty,
          )
        else
          _Podium(entries: top, time: widget.time, part: _part),
        if (rest.isNotEmpty) const SizedBox(height: 14),
        for (final (i, e) in rest.indexed)
          _Slide(
            animation: _part(
              (.45 + i * .05).clamp(0, .9),
              (.75 + i * .05).clamp(.3, 1),
            ),
            child: _Row(entry: e, time: widget.time(e.value)),
          ),
        if (!shown) ...[
          const SizedBox(height: 14),
          _Slide(
            animation: _part(.6, 1),
            child: _MeBar(rank: b.myRank, value: widget.time(b.myValue)),
          ),
        ],
      ],
    );
  }
}

/// Fades [child] in as it slides up a little.
class _Slide extends StatelessWidget {
  final Animation<double> animation;
  final Widget child;
  const _Slide({required this.animation, required this.child});

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: animation,
    child: SlideTransition(
      position: Tween(
        begin: const Offset(0, .25),
        end: Offset.zero,
      ).animate(animation),
      child: child,
    ),
  );
}

/// The top three on their steps: second, first, third, the first highest
/// with a crown. Each step grows up in turn and its learner pops in on it.
class _Podium extends StatelessWidget {
  final List<LeaderEntry> entries;
  final String Function(int value) time;
  final Animation<double> Function(double, double, [Curve]) part;
  const _Podium({
    required this.entries,
    required this.time,
    required this.part,
  });

  @override
  Widget build(BuildContext context) {
    // Second, first, third, as they stand.
    final order = [
      if (entries.length > 1) (entries[1], 1),
      (entries[0], 0),
      if (entries.length > 2) (entries[2], 2),
    ];
    return Row(
      key: const ValueKey('leader-podium'),
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (final (e, place) in order)
          Expanded(
            child: _Step(
              entry: e,
              place: place,
              time: time(e.value),
              grow: part(place * .12, .45 + place * .12, Curves.easeOutBack),
              pop: part(.25 + place * .12, .6 + place * .12, Curves.elasticOut),
            ),
          ),
      ],
    );
  }
}

class _Step extends StatelessWidget {
  final LeaderEntry entry;

  /// 0 for first, 1 for second, 2 for third.
  final int place;
  final String time;
  final Animation<double> grow, pop;
  const _Step({
    required this.entry,
    required this.place,
    required this.time,
    required this.grow,
    required this.pop,
  });

  static const _heights = [104.0, 78.0, 60.0];
  static const _tops = [
    Palette.podiumGold,
    Palette.podiumSilver,
    Palette.podiumBronze,
  ];
  static const _bases = [
    Palette.podiumGoldDeep,
    Palette.podiumSilverDeep,
    Palette.podiumBronzeDeep,
  ];

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final size = place == 0 ? 64.0 : 52.0;
    final name = entry.name.trim().isEmpty ? t.leaderAnonymous : entry.name;
    return Padding(
      key: ValueKey('leader-place-${entry.rank}-${place + 1}'),
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ScaleTransition(
            scale: pop,
            child: Column(
              children: [
                if (place == 0)
                  const Icon(
                    CupertinoIcons.star_circle_fill,
                    size: 24,
                    color: Palette.podiumGoldDeep,
                  ),
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _bases[place],
                  ),
                  child: ProfileAvatar(species: entry.avatar, size: size),
                ),
                const SizedBox(height: 6),
                Text(
                  entry.me ? '$name (${t.leaderYou})' : name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: D.text(13, weight: FontWeight.w700),
                ),
                Text(
                  time,
                  maxLines: 1,
                  style: D.text(
                    12,
                    weight: FontWeight.w600,
                    color: D.secondary,
                  ),
                ),
                const SizedBox(height: 6),
              ],
            ),
          ),
          AnimatedBuilder(
            animation: grow,
            builder: (context, child) => SizedBox(
              height: _heights[place] * grow.value.clamp(0, 1.2),
              child: child,
            ),
            child: Container(
              width: double.infinity,
              alignment: Alignment.topCenter,
              padding: const EdgeInsets.only(top: 8),
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [_tops[place], _bases[place]],
                ),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(14),
                ),
              ),
              child: Text(
                '${entry.rank}',
                style: D.text(26, weight: FontWeight.w900, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A place after the podium.
class _Row extends StatelessWidget {
  final LeaderEntry entry;
  final String time;
  const _Row({required this.entry, required this.time});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final name = entry.name.trim().isEmpty ? t.leaderAnonymous : entry.name;
    return Container(
      key: ValueKey('leader-row-${entry.rank}-$name'),
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.fromLTRB(12, 10, 16, 10),
      decoration: BoxDecoration(
        color: entry.me ? Palette.leaderMe : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: entry.me ? D.green.withValues(alpha: .35) : D.line,
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 30,
            child: Text(
              '${entry.rank}',
              textAlign: TextAlign.center,
              style: D.text(15, weight: FontWeight.w800, color: D.secondary),
            ),
          ),
          const SizedBox(width: 6),
          ProfileAvatar(species: entry.avatar, size: 36),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              entry.me ? '$name (${t.leaderYou})' : name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: D.text(15, weight: FontWeight.w600),
            ),
          ),
          Text(time, style: D.text(14.5, weight: FontWeight.w800)),
        ],
      ),
    );
  }
}
