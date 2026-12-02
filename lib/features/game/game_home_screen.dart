import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../domain/models/models.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import 'choice_screen.dart';
import 'game_glass_button.dart';
import 'game_help_screen.dart';
import 'game_screen.dart';
import 'game_setup_sheet.dart';

/// "Trò chơi từ vựng": the word games side by side, FlowLetter (spell a
/// word from its letters) and Chọn từ (pick the word for a meaning), each
/// with its best score; FlowLetter also offers its unfinished round. A game
/// opens its setup sheet, and its round opens once the sheet has closed.
class GameHomeScreen extends StatefulWidget {
  const GameHomeScreen({super.key});
  @override
  State<GameHomeScreen> createState() => _GameHomeScreenState();
}

class _GameHomeScreenState extends State<GameHomeScreen> {
  Future<void> _open(VocabGame game) async {
    AppScope.read(context).feedback.tap();
    final setup = await sheet<GameSetup>(context, GameSetupSheet(game: game));
    if (setup == null || !mounted) return;
    await go<void>(context, switch (game) {
      VocabGame.flow => GameScreen(
        words: setup.words,
        title: setup.title,
        resume: true,
      ),
      VocabGame.choice => ChoiceScreen(
        words: setup.words,
        title: setup.title,
        timed: setup.timed,
      ),
    });
  }

  void _resume(AppState state) {
    final r = state.gameResume!;
    final words = (r['words'] as List)
        .map((w) => FlashWord.fromJson(Map<String, dynamic>.from(w as Map)))
        .toList();
    go<void>(
      context,
      GameScreen(
        words: words,
        title: r['title'] as String,
        resume: true,
        startIndex: r['index'] as int,
        startScore: r['score'] as int,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    final resume = state.gameResume;
    final white = Colors.white.withValues(alpha: .75);
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Palette.gameTop, Palette.gameMiddle, Palette.gameBottom],
            stops: [0, .45, 1],
          ),
        ),
        // The gradient fills the screen however short the page is.
        child: SizedBox.expand(
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      GameGlassButton(
                        icon: CupertinoIcons.xmark,
                        label: t.close,
                        onTap: () => Navigator.maybePop(context),
                      ),
                      const Spacer(),
                      GameGlassButton(
                        icon: CupertinoIcons.question,
                        label: t.flowGuideLabel,
                        onTap: () => go<void>(context, const GameHelpScreen()),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    t.vocabGamesTitle,
                    key: const ValueKey('game-home-title'),
                    style: D.text(
                      30,
                      weight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    t.vocabGamesTagline,
                    style: D.text(15, weight: FontWeight.w500, color: white),
                  ),
                  const SizedBox(height: 16),
                  _GlassPanel(
                    radius: 18,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          CupertinoIcons.star_fill,
                          size: 16,
                          color: Palette.gameBest,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            t.totalXp(state.totalXp),
                            style: D.text(
                              14,
                              weight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Text(
                          t.gamesPlayed(state.gamesPlayed),
                          style: D.text(13, color: white),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  _Entrance(
                    order: 0,
                    child: _GameCard(
                      key: const ValueKey('play-flowletter'),
                      art: const _FlowArt(),
                      title: 'FlowLetter',
                      tagline: t.flowTagline,
                      best: t.gameBest(state.bestScore),
                      onPlay: () => _open(VocabGame.flow),
                      extra: resume == null
                          ? null
                          : PressFade(
                              key: const ValueKey('game-resume'),
                              onTap: () => _resume(state),
                              child: Container(
                                height: 38,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: .18),
                                  borderRadius: BorderRadius.circular(19),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      CupertinoIcons.arrow_clockwise,
                                      size: 15,
                                      color: Colors.white,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        t.continueTitle(
                                          resume['title'] as String,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: D.text(
                                          13,
                                          weight: FontWeight.w700,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      '${(resume['index'] as int) + 1}/'
                                      '${(resume['words'] as List).length}',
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
                    ),
                  ),
                  const SizedBox(height: 14),
                  _Entrance(
                    order: 1,
                    child: _GameCard(
                      key: const ValueKey('play-choice'),
                      art: const _ChoiceArt(),
                      title: t.choiceTitle,
                      tagline: t.choiceTagline,
                      best: t.gameBest(state.choiceBest),
                      onPlay: () => _open(VocabGame.choice),
                    ),
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: [
                      Expanded(
                        child: _GameButton(
                          icon: Icons.speed_rounded,
                          label: t.difficulty,
                          onTap: () =>
                              go<void>(context, const GameDifficultyScreen()),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _GameButton(
                          icon: CupertinoIcons.gear_solid,
                          label: t.settingsAction,
                          onTap: () =>
                              go<void>(context, const GameSettingsScreen()),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Slides a card up and fades it in when the page opens, one after another.
class _Entrance extends StatelessWidget {
  final int order;
  final Widget child;
  const _Entrance({required this.order, required this.child});

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 420 + order * 120),
      curve: Interval(order * .2, 1, curve: Curves.easeOutCubic),
      builder: (context, v, child) => Opacity(
        opacity: v,
        child: Transform.translate(
          offset: Offset(0, 24 * (1 - v)),
          child: child,
        ),
      ),
      child: child,
    );
  }
}

/// One game: its picture, name, line and best score, and a play button;
/// [extra] below, such as an unfinished round. The whole card plays.
class _GameCard extends StatelessWidget {
  final Widget art;
  final String title, tagline, best;
  final VoidCallback onPlay;
  final Widget? extra;
  const _GameCard({
    super.key,
    required this.art,
    required this.title,
    required this.tagline,
    required this.best,
    required this.onPlay,
    this.extra,
  });

  @override
  Widget build(BuildContext context) => PressFade(
    onTap: onPlay,
    child: Semantics(
      button: true,
      label: '$title. $tagline',
      child: _GlassPanel(
        radius: 26,
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                SizedBox.square(dimension: 72, child: art),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: D.text(
                          20,
                          weight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        tagline,
                        style: D.text(
                          13,
                          color: Colors.white.withValues(alpha: .8),
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(
                            Icons.emoji_events_rounded,
                            size: 15,
                            color: Palette.gameBest,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            best,
                            style: D.text(
                              12.5,
                              weight: FontWeight.w700,
                              color: Palette.gameBest,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    CupertinoIcons.play_fill,
                    size: 20,
                    color: Palette.gameMiddle,
                  ),
                ),
              ],
            ),
            if (extra case final e?) ...[const SizedBox(height: 12), e],
          ],
        ),
      ),
    ),
  );
}

/// FlowLetter's picture: letter tiles, the last one moving into place.
class _FlowArt extends StatelessWidget {
  const _FlowArt();

  @override
  Widget build(BuildContext context) {
    Widget tile(String letter, {double turn = 0}) => Transform.rotate(
      angle: turn,
      child: Container(
        width: 30,
        height: 30,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Palette.gameTileTop, Palette.gameTileBottom],
          ),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.white.withValues(alpha: .35)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .18),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          letter,
          style: D.text(16, weight: FontWeight.w800, color: Colors.white),
        ),
      ),
    );
    return Stack(
      children: [
        Positioned(left: 2, top: 4, child: tile('W', turn: -.12)),
        Positioned(right: 2, top: 4, child: tile('O', turn: .1)),
        Positioned(left: 2, bottom: 4, child: tile('R')),
        Positioned(right: 2, bottom: 4, child: tile('D', turn: .16)),
      ],
    );
  }
}

/// Chọn từ's picture: four answer cards, one ticked green.
class _ChoiceArt extends StatelessWidget {
  const _ChoiceArt();

  @override
  Widget build(BuildContext context) {
    Widget card(bool right) => Container(
      width: 31,
      height: 31,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: right ? D.green : Colors.white.withValues(alpha: .85),
        borderRadius: BorderRadius.circular(9),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .15),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: right
          ? const Icon(
              CupertinoIcons.checkmark_alt,
              size: 18,
              color: Colors.white,
            )
          : Container(
              width: 14,
              height: 4,
              decoration: BoxDecoration(
                color: Palette.gameMiddle.withValues(alpha: .45),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
    );
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [card(false), card(true)],
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [card(false), card(false)],
        ),
      ],
    );
  }
}

/// A frosted panel on the game's gradient backgrounds.
class _GlassPanel extends StatelessWidget {
  final Widget child;
  final double radius;
  final EdgeInsets padding;
  const _GlassPanel({
    required this.child,
    required this.radius,
    required this.padding,
  });
  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(radius),
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .12),
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: Colors.white.withValues(alpha: .22)),
        ),
        child: child,
      ),
    ),
  );
}

/// The frosted buttons under the games: Độ khó, Cài đặt.
class _GameButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _GameButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.zero,
        child: _GlassPanel(
          radius: 25,
          padding: EdgeInsets.zero,
          child: SizedBox(
            height: 50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 18, color: Colors.white),
                const SizedBox(width: 10),
                Text(
                  label,
                  style: D.text(
                    17,
                    weight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

/// Độ khó and Cài đặt are full pages on their own gradients (survey
/// 107/108): a square frosted back button, a white title and frosted rows
/// grouped in the middle.
class _GamePage extends StatelessWidget {
  final String title;
  final List<Color> colors;
  final List<Widget> rows;
  const _GamePage({
    required this.title,
    required this.colors,
    required this.rows,
  });
  @override
  Widget build(BuildContext context) => Scaffold(
    body: DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: colors,
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: SizedBox(
                height: 44,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Text(
                      title,
                      style: D.text(
                        20,
                        weight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GameGlassButton(
                        icon: CupertinoIcons.back,
                        label: context.t.back,
                        square: true,
                        onTap: () => Navigator.maybePop(context),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Column(mainAxisSize: MainAxisSize.min, children: rows),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _gameRow({required Widget child, VoidCallback? onTap, Key? key}) =>
    Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: GestureDetector(
        key: key,
        onTap: onTap,
        child: _GlassPanel(
          radius: 25.5,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: SizedBox(height: 51, child: child),
        ),
      ),
    );

class GameDifficultyScreen extends StatelessWidget {
  const GameDifficultyScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    return _GamePage(
      title: context.t.difficulty,
      colors: const [Palette.difficultyTop, Palette.difficultyBottom],
      rows: [
        for (final level in ['Dễ', 'Vừa', 'Khó'])
          _gameRow(
            key: ValueKey('difficulty-$level'),
            onTap: () => state.setDifficulty(level),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _difficultyName(context.t, level),
                    style: D.text(
                      17,
                      weight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
                Icon(
                  state.difficulty == level
                      ? CupertinoIcons.checkmark_circle_fill
                      : CupertinoIcons.circle,
                  size: 22,
                  color: Colors.white.withValues(
                    alpha: state.difficulty == level ? 1 : .55,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class GameSettingsScreen extends StatelessWidget {
  const GameSettingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    Widget toggle(
      IconData icon,
      String label,
      bool value,
      ValueChanged<bool> on,
    ) => _gameRow(
      child: Row(
        children: [
          SizedBox(width: 26, child: Icon(icon, color: Colors.white)),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              label,
              style: D.text(17, weight: FontWeight.w700, color: Colors.white),
            ),
          ),
          CupertinoSwitch(
            value: value,
            activeTrackColor: D.green,
            onChanged: on,
          ),
        ],
      ),
    );
    return _GamePage(
      title: context.t.settingsAction,
      colors: const [Palette.settingsTop, Palette.settingsBottom],
      rows: [
        toggle(
          CupertinoIcons.speaker_2_fill,
          context.t.sound,
          s.sound,
          s.setSound,
        ),
        toggle(
          CupertinoIcons.device_phone_portrait,
          context.t.hapticFeedback,
          s.haptic,
          s.setHaptic,
        ),
      ],
    );
  }
}

/// A difficulty's name; the stored value stays the Vietnamese word.
String _difficultyName(AppLocalizations t, String level) => switch (level) {
  'Vừa' => t.difficultyMedium,
  'Khó' => t.difficultyHard,
  _ => t.difficultyEasy,
};
