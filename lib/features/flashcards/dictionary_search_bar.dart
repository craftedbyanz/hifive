import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../l10n/l10n.dart';
import '../../widgets/common.dart';
import 'dictionary_screen.dart';

/// A search field look-alike that opens the dictionary, on Home and above
/// the deck list. Words added there go to saved words, which today's review
/// shows first.
class DictionarySearchBar extends StatelessWidget {
  /// The placeholder; the deck list's "look up words to add" by default.
  final String? hint;
  const DictionarySearchBar({super.key, this.hint});
  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: context.t.dictTitle,
    child: PressFade(
      onTap: () => go<void>(context, const DictionaryScreen()),
      child: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: D.line),
        ),
        child: Row(
          children: [
            const Icon(CupertinoIcons.search, size: 21, color: D.ink),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                hint ?? context.t.dictSearchBar,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: D.text(16, color: D.muted),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
