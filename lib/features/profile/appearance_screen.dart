import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import 'settings_kit.dart';

/// Each practice's preview copy (tag, title, number, blurb).
(String, String, String, String) _practiceCopy(
  BuildContext context,
  HomePractice practice,
) => (
  practice.category(context),
  practice.title(context),
  '0${practice.index + 1}',
  practice.blurb(context),
);

/// A card style's name; the stored id stays the English word.
String _styleName(BuildContext context, String style) {
  final t = context.t;
  return switch (style) {
    'Regular' => t.styleRegular,
    'Mono' => t.styleMono,
    'Minimal' => t.styleMinimal,
    _ => t.styleGlass,
  };
}

class AppearanceScreen extends StatefulWidget {
  const AppearanceScreen({super.key});
  @override
  State<AppearanceScreen> createState() => _AppearanceScreenState();
}

class _AppearanceScreenState extends State<AppearanceScreen> {
  final _preview = PageController(viewportFraction: 309 / 361);

  @override
  void dispose() {
    _preview.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    return SettingsPage(
      title: context.t.appearanceTitle,
      padding: const EdgeInsets.fromLTRB(16, 121, 16, 60),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRSuperellipse(
            borderRadius: BorderRadius.circular(32),
            child: Container(
              height: 320,
              color: Palette.settingsPanel,
              child: PageView(
                key: const ValueKey('appearance-preview'),
                controller: _preview,
                padEnds: false,
                children: [
                  for (final practice in HomePractice.values)
                    Padding(
                      padding: const EdgeInsets.only(left: 16, top: 9),
                      child: _PreviewCard(
                        practice: practice,
                        style: s.appearance,
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 31),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 7),
            child: Row(
              children: [
                for (final (i, style) in const [
                  'Regular',
                  'Mono',
                  'Minimal',
                  'Glass',
                ].indexed) ...[
                  if (i > 0) const SizedBox(width: 10),
                  Expanded(
                    child: _StyleTile(
                      style: style,
                      selected: s.appearance == style,
                      onTap: () => s.setAppearance(style),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StyleTile extends StatelessWidget {
  final String style;
  final bool selected;
  final VoidCallback onTap;
  const _StyleTile({
    required this.style,
    required this.selected,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) => PressFade(
    key: ValueKey('appearance-$style'),
    onTap: onTap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      height: 109,
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: selected ? D.ink : Palette.settingsEdge,
            width: selected ? 2 : 1,
          ),
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 10),
          Container(
            width: 59,
            height: 59,
            alignment: Alignment.center,
            decoration: ShapeDecoration(
              color: Palette.settingsPage,
              shape: RoundedSuperellipseBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: _dot,
          ),
          const SizedBox(height: 11),
          Text(
            _styleName(context, style),
            style: D.text(
              12.5,
              weight: FontWeight.w700,
              color: selected ? D.ink : Palette.settingsHint,
              height: 16 / 12.5,
            ),
          ),
        ],
      ),
    ),
  );

  Widget get _dot => Container(
    width: 32,
    height: 32,
    decoration: switch (style) {
      'Mono' => const BoxDecoration(
        color: Palette.iconGrey,
        shape: BoxShape.circle,
      ),
      'Minimal' => BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: Palette.settingsHint, width: 1.5),
      ),
      'Glass' => const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Palette.styleGlassStart, Palette.styleGlassEnd],
        ),
      ),
      _ => const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Palette.styleRegularStart, Palette.styleRegularEnd],
        ),
      ),
    },
  );
}

/// One card of the swipeable preview: the Home card at 88%, clipped by the panel
/// and fading into it at the bottom, in the same look as the Home cards.
class _PreviewCard extends StatelessWidget {
  final HomePractice practice;
  final String style;
  const _PreviewCard({required this.practice, required this.style});
  @override
  Widget build(BuildContext context) {
    final copy = _practiceCopy(context, practice);
    final (fill, ink) = practice.cardLook(style);
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(40)),
      child: DecoratedBox(
        decoration: BoxDecoration(color: fill),
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Positioned(
              left: 80,
              top: -173,
              child: Container(
                width: 348,
                height: 348,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: ink.withValues(alpha: .14),
                    width: 38,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 31,
              top: 32,
              child: Container(
                height: 22,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(11),
                  border: Border.all(color: ink.withValues(alpha: .35)),
                ),
                child: Text(
                  copy.$1,
                  style: D.text(
                    10,
                    weight: FontWeight.w700,
                    color: ink.withValues(alpha: .85),
                    spacing: 1.8,
                    height: 1,
                  ),
                ),
              ),
            ),
            Positioned(
              right: 32,
              top: 32,
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: ink.withValues(alpha: .2),
                  shape: BoxShape.circle,
                ),
                child: Icon(practice.icon, size: 24, color: ink),
              ),
            ),
            Positioned(
              left: 32,
              top: 61,
              child: Text(
                copy.$2,
                style: D.text(
                  33.5,
                  weight: FontWeight.w800,
                  color: ink,
                  spacing: -.7,
                  height: 44 / 33.5,
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: 196,
              height: 55,
              child: ClipRect(
                child: OverflowBox(
                  alignment: Alignment.topCenter,
                  maxHeight: 146,
                  child: Transform.translate(
                    offset: const Offset(0, -32),
                    child: Text(
                      copy.$3,
                      textAlign: TextAlign.center,
                      style: D.text(
                        112,
                        weight: FontWeight.w800,
                        color: ink.withValues(alpha: .18),
                        height: 146 / 112,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 32,
              top: 296,
              child: Text(
                copy.$4,
                style: D.text(13.5, color: ink, height: 18 / 13.5),
              ),
            ),
            const Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: [.77, 1],
                      colors: [
                        Palette.settingsPanelClear,
                        Palette.settingsPanel,
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
