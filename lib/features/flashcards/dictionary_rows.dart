part of 'dictionary_screen.dart';

class _SearchField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focus;
  final VoidCallback onSubmitted;

  /// Opens the scan; null where it can't run.
  final void Function(BuildContext anchor)? onScan;
  const _SearchField({
    required this.controller,
    required this.focus,
    required this.onSubmitted,
    required this.onScan,
  });

  @override
  Widget build(BuildContext context) => Container(
    height: 48,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: D.line),
    ),
    child: Row(
      children: [
        const SizedBox(width: 18),
        const Icon(CupertinoIcons.search, size: 21, color: D.ink),
        const SizedBox(width: 10),
        Expanded(
          child: TextField(
            key: const ValueKey('dict-search-field'),
            controller: controller,
            focusNode: focus,
            autocorrect: false,
            enableSuggestions: false,
            textCapitalization: TextCapitalization.none,
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => onSubmitted(),
            style: D.text(17),
            decoration: InputDecoration(
              isCollapsed: true,
              filled: false,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              contentPadding: EdgeInsets.zero,
              hintText: context.t.dictSearchHint,
              hintStyle: D.text(17, color: D.muted),
            ),
          ),
        ),
        ListenableBuilder(
          listenable: controller,
          builder: (context, _) => controller.text.isEmpty
              ? switch (onScan) {
                  null => const SizedBox(width: 16),
                  final scan => Semantics(
                    button: true,
                    label: context.t.dictScan,
                    child: Builder(
                      builder: (anchor) => PressFade(
                        key: const ValueKey('dict-scan'),
                        onTap: () => scan(anchor),
                        child: const SizedBox(
                          width: 48,
                          height: 44,
                          child: Icon(
                            CupertinoIcons.camera_viewfinder,
                            size: 22,
                            color: D.ink,
                          ),
                        ),
                      ),
                    ),
                  ),
                }
              : Semantics(
                  button: true,
                  label: context.t.dictClear,
                  child: PressFade(
                    key: const ValueKey('dict-clear'),
                    onTap: () {
                      controller.clear();
                      focus.requestFocus();
                    },
                    child: const SizedBox(
                      width: 44,
                      height: 44,
                      child: Icon(
                        CupertinoIcons.xmark_circle_fill,
                        size: 20,
                        color: D.ink,
                      ),
                    ),
                  ),
                ),
        ),
      ],
    ),
  );
}

class _Notice extends StatelessWidget {
  final bool downloading;
  const _Notice({required this.downloading});

  @override
  Widget build(BuildContext context) => Padding(
    key: const ValueKey('dict-notice'),
    padding: const EdgeInsets.fromLTRB(24, 10, 24, 0),
    child: Row(
      children: [
        if (downloading)
          const CupertinoActivityIndicator(radius: 7)
        else
          const Icon(CupertinoIcons.wifi_slash, size: 15, color: D.secondary),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            downloading ? context.t.dictDownloading : context.t.dictOffline,
            style: D.text(12.5, color: D.secondary),
          ),
        ),
      ],
    ),
  );
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 10, 4, 8),
    child: CapsLabel(text.toUpperCase()),
  );
}

class _Message extends StatelessWidget {
  final String title, body;
  const _Message({required this.title, this.body = ''});
  @override
  Widget build(BuildContext context) => Padding(
    key: const ValueKey('dict-message'),
    padding: const EdgeInsets.fromLTRB(4, 24, 4, 12),
    child: Column(
      children: [
        const Icon(CupertinoIcons.search, size: 40, color: D.muted),
        const SizedBox(height: 12),
        Text(
          title,
          textAlign: TextAlign.center,
          style: D.text(17, weight: FontWeight.w700),
        ),
        if (body.isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(
            body,
            textAlign: TextAlign.center,
            style: D.text(14, color: D.secondary),
          ),
        ],
      ],
    ),
  );
}

/// The empty search: recent lookups, then words at the learner's level.
class _Start extends StatelessWidget {
  final List<String> recent;
  final Future<List<DictEntry>>? toLearn;
  final String level;
  final ValueChanged<String> onLookUp;
  final VoidCallback onClear, onManual;
  final Widget Function(DictEntry) rowFor;
  const _Start({
    required this.recent,
    required this.toLearn,
    required this.level,
    required this.onLookUp,
    required this.onClear,
    required this.onManual,
    required this.rowFor,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return ListView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        MediaQuery.paddingOf(context).bottom + 24,
      ),
      children: [
        if (recent.isNotEmpty) ...[
          Row(
            children: [
              Expanded(child: _SectionLabel(t.dictRecent)),
              Semantics(
                button: true,
                label: t.dictClearRecent,
                child: PressFade(
                  key: const ValueKey('dict-clear-recent'),
                  onTap: onClear,
                  child: const SizedBox(
                    width: 44,
                    height: 44,
                    child: Icon(
                      CupertinoIcons.xmark,
                      size: 15,
                      color: D.secondary,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final w in recent)
                PressFade(
                  key: ValueKey('dict-recent-$w'),
                  onTap: () => onLookUp(w),
                  child: Container(
                    height: 44,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: D.line),
                    ),
                    child: Center(
                      widthFactor: 1,
                      child: Text(
                        w,
                        style: D.text(15, weight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
        ],
        FutureBuilder<List<DictEntry>>(
          future: toLearn,
          builder: (context, snap) {
            final words = snap.data ?? const [];
            if (words.isEmpty) return const SizedBox.shrink();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _SectionLabel(t.dictForYou(level)),
                for (final e in words) rowFor(e),
              ],
            );
          },
        ),
        const SizedBox(height: 8),
        DictManualRow(label: t.dictManualPlain, onTap: onManual),
        const _KeyboardSpace(),
      ],
    );
  }
}

/// Room at the end of a list for the keyboard, so the last rows can scroll
/// above it. Only this rebuilds as the keyboard moves.
class _KeyboardSpace extends StatelessWidget {
  const _KeyboardSpace();
  @override
  Widget build(BuildContext context) =>
      SizedBox(height: MediaQuery.viewInsetsOf(context).bottom);
}
