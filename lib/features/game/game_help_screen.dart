import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../l10n/l10n.dart';
import '../../widgets/common.dart';
import 'game_glass_button.dart';

/// How to play the vocabulary games, on the games' green: FlowLetter and
/// Chọn từ, one tab each. Each step has a card with a small live example
/// (the letters move into place, an answer lights up when tapped), then a
/// card of tips.
class GameHelpScreen extends StatefulWidget {
  /// The tab to open on: 0 FlowLetter, 1 Chọn từ.
  final int tab;
  const GameHelpScreen({super.key, this.tab = 0});
  @override
  State<GameHelpScreen> createState() => _GameHelpScreenState();
}

class _GameHelpScreenState extends State<GameHelpScreen> {
  late int _tab = widget.tab;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Palette.gameTop, Palette.gameMiddle, Palette.gameBottom],
            stops: [0, .5, 1],
          ),
        ),
        child: SizedBox.expand(
          child: SafeArea(
            bottom: false,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: GameGlassButton(
                          icon: Icons.chevron_left_rounded,
                          label: t.back,
                          onTap: () => Navigator.maybePop(context),
                        ),
                      ),
                      Text(
                        t.guide,
                        style: D.text(
                          17,
                          weight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: CupertinoSlidingSegmentedControl<int>(
                    key: const ValueKey('game-help-tabs'),
                    groupValue: _tab,
                    backgroundColor: Colors.white.withValues(alpha: .14),
                    thumbColor: Colors.white.withValues(alpha: .9),
                    onValueChanged: (v) => setState(() => _tab = v ?? 0),
                    children: {
                      for (final (i, label) in [
                        'FlowLetter',
                        t.choiceTitle,
                      ].indexed)
                        i: Padding(
                          key: ValueKey('game-help-tab-$i'),
                          padding: const EdgeInsets.symmetric(vertical: 7),
                          child: Text(
                            label,
                            style: D.text(
                              13.5,
                              weight: FontWeight.w700,
                              color: _tab == i ? D.ink : Colors.white,
                            ),
                          ),
                        ),
                    },
                  ),
                ),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    child: ListView(
                      key: ValueKey('game-help-$_tab'),
                      padding: EdgeInsets.fromLTRB(
                        20,
                        24,
                        20,
                        MediaQuery.paddingOf(context).bottom + 28,
                      ),
                      children: _tab == 0 ? _flow(t) : _choice(t),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _flow(AppLocalizations t) => [
    const Center(child: _Tiles('FLOW')),
    const SizedBox(height: 14),
    _Title(t.gameHowToTitle),
    const SizedBox(height: 22),
    _Step(
      n: 1,
      icon: CupertinoIcons.scope,
      title: t.gameGoal,
      body: t.gameGoalBody,
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _Tiles('ATC', size: 34),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Icon(
              CupertinoIcons.arrow_right,
              size: 18,
              color: Colors.white,
            ),
          ),
          _Tiles('CAT', size: 34, right: true),
        ],
      ),
    ),
    _Step(
      n: 2,
      icon: CupertinoIcons.hand_draw_fill,
      title: t.gameMove,
      body: t.gameMoveBody,
      child: const _MoveDemo(),
    ),
    _Step(
      n: 3,
      icon: CupertinoIcons.hand_thumbsup_fill,
      title: t.gameDone,
      body: t.gameDoneBody,
      child: const Center(child: _Tiles('DOG', size: 34, right: true)),
    ),
    _Tips(
      tips: [
        (CupertinoIcons.device_phone_landscape, t.flowTipRotate),
        (CupertinoIcons.textformat_size, t.flowTipZoom),
        (CupertinoIcons.lightbulb_fill, t.flowTipHint),
      ],
    ),
  ];

  List<Widget> _choice(AppLocalizations t) => [
    const Center(child: _Tiles('?', size: 48)),
    const SizedBox(height: 14),
    _Title(t.choiceHowToTitle),
    const SizedBox(height: 22),
    _Step(
      n: 1,
      icon: CupertinoIcons.scope,
      title: t.gameGoal,
      body: t.choiceGoalBody,
      child: const _ChoiceDemo(),
    ),
    _Step(
      n: 2,
      icon: CupertinoIcons.star_fill,
      title: t.choicePointsTitle,
      body: t.choicePointsBody,
    ),
    _Step(
      n: 3,
      icon: CupertinoIcons.arrow_2_circlepath,
      title: t.choiceReviewTitle,
      body: t.choiceReviewBody,
    ),
    _Tips(
      tips: [
        (CupertinoIcons.timer, t.choiceTipTimer),
        (CupertinoIcons.lightbulb_fill, t.choiceTipHint),
        (CupertinoIcons.arrow_counterclockwise, t.choiceTipMissed),
      ],
    ),
  ];
}

class _Title extends StatelessWidget {
  final String text;
  const _Title(this.text);
  @override
  Widget build(BuildContext context) => Text(
    text,
    textAlign: TextAlign.center,
    style: D.text(21, weight: FontWeight.w800, color: Colors.white),
  );
}

/// A frosted card like the game's own buttons.
class _Glass extends StatelessWidget {
  final Widget child;
  const _Glass({required this.child});
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: .12),
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: Colors.white.withValues(alpha: .22)),
    ),
    child: child,
  );
}

/// A numbered step: its icon and title, what to do, and an example.
class _Step extends StatelessWidget {
  final int n;
  final IconData icon;
  final String title, body;
  final Widget? child;
  const _Step({
    required this.n,
    required this.icon,
    required this.title,
    required this.body,
    this.child,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: _Glass(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 22,
                height: 22,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: .25),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$n',
                  style: D.text(
                    11.5,
                    weight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Icon(icon, size: 17, color: Colors.white),
              const SizedBox(width: 7),
              Text(
                title,
                style: D.text(16, weight: FontWeight.w800, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            body,
            style: D.text(
              13,
              color: Colors.white.withValues(alpha: .78),
              height: 1.4,
            ),
          ),
          if (child != null) ...[
            const SizedBox(height: 14),
            SizedBox(width: double.infinity, child: child),
          ],
        ],
      ),
    ),
  );
}

/// [word]'s letters as the game's tiles; [right] tints them as spelled.
class _Tiles extends StatelessWidget {
  final String word;
  final double size;
  final bool right;
  const _Tiles(this.word, {this.size = 40, this.right = false});

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (final l in word.split(''))
        Padding(
          padding: EdgeInsets.symmetric(horizontal: size * .08),
          child: _Tile(l, size: size, right: right),
        ),
    ],
  );
}

class _Tile extends StatelessWidget {
  final String letter;
  final double size;
  final bool right, lifted;
  const _Tile(
    this.letter, {
    required this.size,
    this.right = false,
    this.lifted = false,
  });

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: right
          ? D.lime.withValues(alpha: .45)
          : Colors.white.withValues(alpha: lifted ? .32 : .14),
      shape: BoxShape.circle,
      border: Border.all(
        color: Colors.white.withValues(alpha: lifted ? .75 : .4),
        width: lifted ? 1.5 : 1,
      ),
      boxShadow: lifted
          ? [
              BoxShadow(
                color: Colors.black.withValues(alpha: .25),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ]
          : null,
    ),
    child: Text(
      letter,
      textScaler: TextScaler.noScaling,
      style: D.text(size * .46, weight: FontWeight.w800, color: Colors.white),
    ),
  );
}

/// A T C, and on a tap the C is picked up, carried to the front and let
/// go: C A T. A tap again puts it back.
class _MoveDemo extends StatefulWidget {
  const _MoveDemo();
  @override
  State<_MoveDemo> createState() => _MoveDemoState();
}

class _MoveDemoState extends State<_MoveDemo> {
  static const _size = 38.0, _step = 48.0;
  var _lifted = false, _moved = false;
  final _timers = <Timer>[];

  @override
  void dispose() {
    for (final t in _timers) {
      t.cancel();
    }
    super.dispose();
  }

  void _play() {
    for (final t in _timers) {
      t.cancel();
    }
    _timers.clear();
    final to = !_moved;
    setState(() => _lifted = true);
    _timers
      ..add(
        Timer(const Duration(milliseconds: 220), () {
          if (mounted) setState(() => _moved = to);
        }),
      )
      ..add(
        Timer(const Duration(milliseconds: 820), () {
          if (mounted) setState(() => _lifted = false);
        }),
      );
  }

  @override
  Widget build(BuildContext context) {
    // Places in the row: A T C before, C A T after.
    final at = _moved
        ? const {'C': 0, 'A': 1, 'T': 2}
        : const {'A': 0, 'T': 1, 'C': 2};
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: _step * 3,
          height: _size + 16,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              for (final l in ['A', 'T', 'C'])
                AnimatedPositioned(
                  key: ValueKey('demo-$l'),
                  duration: const Duration(milliseconds: 520),
                  curve: Curves.easeInOutCubic,
                  left: at[l]! * _step + (_step - _size) / 2,
                  top: l == 'C' && _lifted ? 0 : 8,
                  child: AnimatedScale(
                    scale: l == 'C' && _lifted ? 1.18 : 1,
                    duration: const Duration(milliseconds: 180),
                    curve: Curves.easeOutBack,
                    child: _Tile(
                      l,
                      size: _size,
                      lifted: l == 'C' && _lifted,
                      right: _moved && !_lifted,
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        PressFade(
          key: const ValueKey('game-help-demo-move'),
          onTap: _play,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .18),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  CupertinoIcons.hand_point_right_fill,
                  size: 14,
                  color: Colors.white,
                ),
                const SizedBox(width: 6),
                Text(
                  context.t.tapToSee,
                  style: D.text(
                    12,
                    weight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// "con mèo" and four words: a tap shows the right one in green and a
/// wrong pick in red; a tap again clears it.
class _ChoiceDemo extends StatefulWidget {
  const _ChoiceDemo();
  @override
  State<_ChoiceDemo> createState() => _ChoiceDemoState();
}

class _ChoiceDemoState extends State<_ChoiceDemo> {
  static const _answers = ['cap', 'cat', 'cut', 'coat'];
  String? _picked;

  @override
  Widget build(BuildContext context) {
    final done = _picked != null;
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 14),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text('con mèo', style: D.text(18, weight: FontWeight.w800)),
        ),
        const SizedBox(height: 10),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 3.2,
          children: [
            for (final a in _answers)
              PressFade(
                key: ValueKey('game-help-answer-$a'),
                onTap: () =>
                    setState(() => _picked = _picked == null ? a : null),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: done && a == 'cat'
                        ? D.green
                        : done && a == _picked
                        ? Palette.wrong
                        : Colors.white.withValues(alpha: done ? .08 : .16),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: .3),
                    ),
                  ),
                  child: Text(
                    a,
                    style: D.text(
                      15,
                      weight: FontWeight.w700,
                      color: Colors.white.withValues(
                        alpha: done && a != 'cat' && a != _picked ? .5 : 1,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          context.t.helpTryIt,
          style: D.text(11.5, color: Colors.white.withValues(alpha: .6)),
        ),
      ],
    );
  }
}

/// The tips card: an icon and a line each.
class _Tips extends StatelessWidget {
  final List<(IconData, String)> tips;
  const _Tips({required this.tips});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 6),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              CupertinoIcons.lightbulb_fill,
              size: 17,
              color: Palette.gameBest,
            ),
            const SizedBox(width: 6),
            Text(
              context.t.helpTips,
              style: D.text(15, weight: FontWeight.w800, color: Colors.white),
            ),
          ],
        ),
        const SizedBox(height: 10),
        _Glass(
          child: Column(
            children: [
              for (final (i, (icon, text)) in tips.indexed) ...[
                if (i > 0) const SizedBox(height: 10),
                Row(
                  children: [
                    Icon(
                      icon,
                      size: 16,
                      color: Colors.white.withValues(alpha: .85),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        text,
                        style: D.text(
                          13,
                          color: Colors.white.withValues(alpha: .85),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    ),
  );
}
