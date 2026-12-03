import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../domain/garden/garden.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import '../../widgets/garden/garden_art.dart';
import '../flashcards/flashcards.dart';
import '../game/game.dart';
import '../information/information.dart';
import 'home_design.dart';
import 'home_mini_art.dart';

/// The lower half of Home, measured against survey screenshots 91 and 92.
class HomeLowerContent extends StatelessWidget {
  const HomeLowerContent({super.key});
  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    t.homeSuggestTitle,
                    style: D.text(
                      20,
                      weight: FontWeight.w700,
                      spacing: -.4,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 3),
              Text(t.homeSuggestSubtitle, style: HomeDesign.body),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // Each opens a deck of the dictionary's words on its topics, the
        // learner choosing only how many; "surprise me" takes any topic.
        RecommendationRow(
          items: [
            (t.topicSurprise, CupertinoIcons.sparkles, 38.0, true, 16, []),
            (
              t.topicTravel,
              CupertinoIcons.airplane,
              41.0,
              false,
              2,
              ['travel', 'places'],
            ),
            (
              t.topicBusiness,
              CupertinoIcons.briefcase_fill,
              42.0,
              false,
              0,
              ['work', 'money'],
            ),
            (t.topicFood, Icons.restaurant_rounded, 40.0, false, 1, ['food']),
            (
              t.topicShopping,
              Icons.shopping_bag_rounded,
              40.0,
              false,
              10,
              ['clothes', 'money'],
            ),
          ],
        ),
        const SizedBox(height: 12),
        RecommendationRow(
          items: [
            (
              t.topicHealth,
              CupertinoIcons.heart_fill,
              40.0,
              false,
              19,
              ['health', 'body'],
            ),
            (
              t.topicSocial,
              CupertinoIcons.bubble_left_bubble_right_fill,
              46.0,
              false,
              14,
              ['people', 'feelings', 'politics'],
            ),
            (
              'IELTS',
              Icons.school_rounded,
              44.0,
              false,
              5,
              ['education', 'science', 'technology', 'law'],
            ),
            (
              t.topicLife,
              CupertinoIcons.sun_max_fill,
              42.0,
              false,
              22,
              ['home', 'time', 'nature'],
            ),
            (
              t.topicEntertainment,
              Icons.movie_rounded,
              40.0,
              false,
              18,
              ['entertainment', 'sports', 'arts'],
            ),
          ],
        ),
        const SizedBox(height: 23.5),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: HomeFlashcardPromo(
            onTap: () => go<void>(context, const DeckListScreen()),
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(24, 23, 24, 24),
          child: Divider(height: 1, color: Palette.homeDivider),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: HomeGamePromo(
            onTap: () => go<void>(context, const GameHomeScreen()),
          ),
        ),
        const SizedBox(height: 23),
        Padding(
          padding: const EdgeInsets.only(left: 16, right: 26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hifive 101',
                style: D.text(
                  20,
                  weight: FontWeight.w700,
                  spacing: -.4,
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                context.t.home101Body,
                style: D.text(13, color: D.secondary, height: 17 / 13),
              ),
            ],
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 191,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: helpCount,
            separatorBuilder: (_, _) => const SizedBox(width: 16),
            itemBuilder: (_, i) => HomeHelpCard(index: helpOrder[i]),
          ),
        ),
      ],
    );
  }
}

class RecommendationRow extends StatelessWidget {
  /// Label, icon, where the label starts inside the chip, whether it is the
  /// highlighted "surprise me" chip, the new deck's icon (`deckIcons`) and
  /// the dictionary topics it takes words from (none: any). Chips size to
  /// their label, so every language fits.
  final List<(String, IconData, double, bool, int, List<String>)> items;
  const RecommendationRow({super.key, required this.items});
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 38,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(width: 9),
      itemBuilder: (_, i) {
        final item = items[i], special = item.$4;
        return Material(
          color: special ? Palette.chipSpecial : Colors.white,
          borderRadius: BorderRadius.circular(24),
          child: InkWell(
            key: ValueKey('home-topic-${item.$1}'),
            borderRadius: BorderRadius.circular(24),
            onTap: () {
              AppScope.read(context).feedback.tap();
              openTopicDeck(
                context,
                title: item.$1,
                icon: item.$5,
                topics: item.$6,
              );
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(width: 14),
                SizedBox(
                  width: item.$3 - 14 - 4,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Icon(
                      item.$2,
                      size: item.$3 > 44 ? 22 : 19,
                      color: special ? Palette.chipSpecialIcon : D.secondary,
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  item.$1,
                  maxLines: 1,
                  softWrap: false,
                  style: D.text(
                    13.5,
                    weight: special ? FontWeight.w700 : FontWeight.w600,
                    color: special ? Palette.chipSpecialText : Palette.chipInk,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}

class HomeFlashcardPromo extends StatelessWidget {
  final VoidCallback onTap;
  const HomeFlashcardPromo({super.key, required this.onTap});
  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: context.t.openFlashcards,
    child: GestureDetector(
      onTap: onTap,
      child: AspectRatio(
        aspectRatio: 361 / 209,
        child: ClipRSuperellipse(
          borderRadius: BorderRadius.circular(28),
          child: FittedBox(
            fit: BoxFit.fill,
            child: SizedBox(
              width: 361,
              height: 209,
              child: DecoratedBox(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Palette.flashcardPromoStart,
                      Palette.flashcardPromoEnd,
                    ],
                  ),
                ),
                child: Stack(
                  children: [
                    // The reference is lighter toward the top right.
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            center: const Alignment(.35, -.9),
                            radius: 1.1,
                            colors: [
                              Colors.white.withValues(alpha: .14),
                              Colors.white.withValues(alpha: 0),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 20,
                      top: 29,
                      width: 155,
                      child: Text(
                        context.t.flashPromoTitle,
                        style: D.text(
                          19.2,
                          weight: FontWeight.w700,
                          color: Colors.white,
                          height: 24.5 / 19.2,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 20,
                      top: 89,
                      width: 175,
                      child: Text(
                        context.t.flashPromoBody,
                        style: D.text(
                          13,
                          color: Colors.white.withValues(alpha: .86),
                          height: 15.2 / 13,
                          spacing: -.35,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 20,
                      top: 148,
                      child: Container(
                        height: 31,
                        padding: const EdgeInsets.only(left: 14, right: 11),
                        decoration: BoxDecoration(
                          color: Palette.promoAccent,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Row(
                          children: [
                            Text(
                              context.t.openFlashcards,
                              style: D.text(
                                12.1,
                                weight: FontWeight.w700,
                                color: Palette.promoInk,
                              ),
                            ),
                            const SizedBox(width: 7),
                            const Icon(
                              Icons.arrow_forward_rounded,
                              size: 16,
                              color: Palette.promoInk,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      right: 19,
                      top: 23,
                      child: PromoWordCard(
                        word: 'Resilient',
                        meaning: context.t.sampleResilientMeaning,
                        angle: .1,
                      ),
                    ),
                    Positioned(
                      right: 19,
                      top: 108,
                      child: PromoWordCard(
                        word: 'Acquire',
                        meaning: context.t.sampleAcquireMeaning,
                        angle: -.03,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class PromoWordCard extends StatelessWidget {
  final String word, meaning;
  final double angle;
  const PromoWordCard({
    super.key,
    required this.word,
    required this.meaning,
    required this.angle,
  });
  @override
  Widget build(BuildContext context) => Transform.rotate(
    angle: angle,
    child: Container(
      width: 128,
      height: 76,
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: Palette.promoCard,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(word, style: D.text(12, weight: FontWeight.w700)),
          const SizedBox(height: 2),
          Text(
            meaning,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: D.text(11, color: D.secondary),
          ),
          const SizedBox(height: 3),
          Container(
            width: 55,
            height: 4,
            decoration: BoxDecoration(
              color: Palette.promoCardLine,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ),
    ),
  );
}

class HomeGamePromo extends StatelessWidget {
  final VoidCallback onTap;
  const HomeGamePromo({super.key, required this.onTap});
  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: '${context.t.vocabGamesTitle} — ${context.t.tryNow}',
    child: GestureDetector(
      onTap: onTap,
      child: AspectRatio(
        aspectRatio: 361 / 120,
        child: ClipRSuperellipse(
          borderRadius: BorderRadius.circular(24),
          child: FittedBox(
            fit: BoxFit.fill,
            child: SizedBox(
              width: 361,
              height: 120,
              child: DecoratedBox(
                // The green of the games' own page, so the card and
                // the page it opens read as one place.
                decoration: const BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(.16, .03),
                    radius: 1.7,
                    colors: [
                      Palette.gameTop,
                      Palette.gameMiddle,
                      Palette.gameBottom,
                    ],
                    stops: [0, .45, 1],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      left: 16,
                      top: 11,
                      child: Text(
                        context.t.vocabGamesTitle,
                        style: D.text(
                          15.2,
                          weight: FontWeight.w700,
                          color: Colors.white,
                          height: 20 / 15.2,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 16,
                      top: 32,
                      child: Text(
                        context.t.vocabGamesPromo,
                        style: D.text(
                          11.15,
                          color: Colors.white.withValues(alpha: .7),
                          height: 15 / 11.15,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 16,
                      top: 20,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: .2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          context.t.tryNow,
                          style: D.text(
                            10,
                            weight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 75,
                      top: 68.5,
                      child: Row(
                        children: [
                          for (final letter in 'HELLO'.split(''))
                            Container(
                              width: 35.5,
                              height: 35.5,
                              margin: const EdgeInsets.only(right: 8.4),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: .17),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: .24),
                                ),
                              ),
                              child: Text(
                                letter,
                                style: D.text(
                                  22,
                                  weight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class HomeHelpCard extends StatelessWidget {
  final int index;
  const HomeHelpCard({super.key, required this.index});
  @override
  Widget build(BuildContext context) => SizedBox(
    width: 160,
    child: Material(
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(24)),
      child: InkWell(
        onTap: () => go<void>(context, HelpScreen(index: index)),
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              height: 120,
              // hifive's own cards have their own art; the rest keep theirs.
              child: switch (index) {
                0 => const LogoStoryArt(),
                8 => const GardenFeatureArt(),
                9 => const ListenFeatureArt(),
                10 => const CommunityFeatureArt(),
                11 => const SpeakFeatureArt(),
                12 => const ReadFeatureArt(),
                _ => CustomPaint(painter: HomeMiniArtwork(index - 1)),
              },
            ),
            if (index == 5)
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                height: 120,
                child: LayoutBuilder(
                  builder: (_, box) => Stack(
                    children: [
                      Positioned(
                        left: homeMiniFlameCenter.dx * box.maxWidth / 160 - 10,
                        top: homeMiniFlameCenter.dy - 10,
                        child: const StreakFlame(size: 20),
                      ),
                    ],
                  ),
                ),
              ),
            Positioned(
              left: 16,
              right: 16,
              top: 131,
              child: Text(
                // The reference breaks this title after the colon.
                helpTitle(context.t, index).replaceFirst('Game: ', 'Game:\n'),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: D.text(
                  16,
                  weight: FontWeight.w700,
                  spacing: -.55,
                  height: 19.5 / 16,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// The way into the garden, where Home used to offer Hifive Plus: the study
/// tree growing now on a patch of sunlit grass, over the logo's indigo.
class HomeGardenBanner extends StatelessWidget {
  final VoidCallback onTap;
  const HomeGardenBanner({super.key, required this.onTap});

  /// The height the Plus banner had here.
  static const height = 101.0;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    final growing = state.gardenStats.growing;
    return Semantics(
      button: true,
      label: '${t.homeGardenTitle} — ${t.homeGardenOpen}',
      child: GestureDetector(
        key: const ValueKey('home-garden'),
        onTap: onTap,
        child: ClipRSuperellipse(
          borderRadius: BorderRadius.circular(28),
          child: Container(
            height: height,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Palette.focusSkyTop, Palette.focusSkyBottom],
              ),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 96,
                  child: OverflowBox(
                    // Raised so the sunlit patch sits inside the banner.
                    alignment: const Alignment(0, .6),
                    maxWidth: 132,
                    maxHeight: 132,
                    child: TreeArt(
                      species: state.studySpecies,
                      size: 132,
                      growth: .05 + .95 * growing / reviewsPerTree,
                      thirsty: state.gardenStats.wilting,
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          t.homeGardenTitle,
                          style: D.text(
                            15,
                            weight: FontWeight.w700,
                            color: Colors.white,
                            height: 20 / 15,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          t.homeGardenBody,
                          maxLines: 2,
                          style: D.text(
                            11.5,
                            color: Colors.white.withValues(alpha: .9),
                            height: 14.5 / 11.5,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(99),
                                child: LinearProgressIndicator(
                                  value: growing / reviewsPerTree,
                                  minHeight: 5,
                                  color: Colors.white,
                                  backgroundColor: Colors.white.withValues(
                                    alpha: .25,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '$growing/$reviewsPerTree',
                              style: D.text(
                                11,
                                weight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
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
}
