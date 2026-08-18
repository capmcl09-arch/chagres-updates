// Chagres Initiative — Activity Timeline
//
// A standalone Flutter web app served at updates.chagresinitiative.org.
// Content lives in lib/timeline_data.dart; this file is layout only.

import 'dart:math' as math;

import 'package:flutter/material.dart';
// ScrollDirection is exported only by rendering.dart, not by material.dart.
import 'package:flutter/rendering.dart' show ScrollDirection;
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import 'timeline_data.dart';

void main() {
  runApp(const ChagresUpdatesApp());
}

/// Palette lifted from the main site so the two read as one project.
class Palette {
  const Palette._();

  static const Color navy = Color(0xFF0C1328);
  static const Color navy2 = Color(0xFF101A2F);
  static const Color card = Color(0xFF13203A);
  static const Color cardOpen = Color(0xFF1A2B49);
  static const Color green = Color(0xFF16402E);
  static const Color gold = Color(0xFFE0B660);
  static const Color goldLight = Color(0xFFFFE9A8);
  static const Color blue = Color(0xFF0051BA);
  static const Color blueLight = Color(0xFF77A7D9);
  static const Color text = Color(0xFFE8F1FF);
  static const Color muted = Color(0xFFAEBACE);
  static const Color body = Color(0xFFDCE6F7);
}

/// Every fixed string on the page, in both languages.
class Strings {
  const Strings._();

  static const Map<String, String> _en = <String, String>{
    'title': 'Activity Timeline',
    'lede':
        'Participatory research mapping with the Indigenous communities of '
        'Chagres National Park, Panama.',
    'credit': 'University of Kansas · 2025–2026',
    'home': 'Main site',
    'expand': 'Expand all',
    'collapse': 'Collapse all',
    'institutions': 'Institutions',
    'participants': 'Participants',
    'updated': 'Last updated August 2026',
    'top': 'Back to top',
  };

  static const Map<String, String> _es = <String, String>{
    'title': 'Cronología de Actividades',
    'lede':
        'Mapeo participativo de investigación con las comunidades indígenas '
        'del Parque Nacional Chagres, Panamá.',
    'credit': 'Universidad de Kansas · 2025–2026',
    'home': 'Sitio principal',
    'expand': 'Expandir todo',
    'collapse': 'Contraer todo',
    'institutions': 'Instituciones',
    'participants': 'Participantes',
    'updated': 'Última actualización: agosto de 2026',
    'top': 'Volver arriba',
  };

  static String of(String lang, String key) {
    final Map<String, String> table = lang == 'es' ? _es : _en;
    return table[key] ?? key;
  }
}

/// Layout constants. Everything below reads from these rather than
/// sprinkling magic numbers around.
class Breaks {
  const Breaks._();

  /// The reading column never grows past this, however wide the screen is.
  static const double contentMax = 940;

  /// Palm margins only appear once there is room for them beside the reading
  /// column without crowding it. contentMax + 2 * (90 minimum + 24 gap).
  static const double palms = 1180;

  /// Below this, type and padding step down for phones.
  static const double mobile = 700;

  /// Height of the pinned season bar.
  static const double barHeight = 58;

  /// Space above each season header, so a jump link never parks the header
  /// underneath the pinned bar.
  ///
  /// This is load-bearing: `SliverPadding` does not forward a child's
  /// `maxScrollObstructionExtent`, so `ensureVisible` does NOT compensate for
  /// the pinned bar. Keep this comfortably larger than [barHeight].
  static const double seasonTopGap = barHeight + 16;
}

class ChagresUpdatesApp extends StatefulWidget {
  const ChagresUpdatesApp({super.key});

  @override
  State<ChagresUpdatesApp> createState() => _ChagresUpdatesAppState();
}

class _ChagresUpdatesAppState extends State<ChagresUpdatesApp> {
  String _language = 'en';

  void _setLanguage(String lang) {
    setState(() => _language = lang);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Activity Timeline · Chagres Initiative',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Palette.navy,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Palette.blue,
          brightness: Brightness.dark,
        ).copyWith(surface: Palette.navy2),
        dividerColor: Colors.transparent,
        // The scroll view fills the window, so the scrollbar tracks the outer
        // edge — over the palm photo. Give the thumb enough contrast for that.
        scrollbarTheme: ScrollbarThemeData(
          thumbColor: WidgetStateProperty.all(const Color(0x8CE0B660)),
          radius: const Radius.circular(8),
          thickness: WidgetStateProperty.all(8.0),
        ),
        // Body text uses Flutter's bundled default; only the display face is
        // fetched from Google Fonts, exactly as the main site does. That
        // keeps one font request instead of two, and the page still reads
        // correctly if the fetch fails.
        textTheme: ThemeData(brightness: Brightness.dark).textTheme.apply(
          bodyColor: Palette.text,
          displayColor: Palette.text,
        ),
      ),
      home: TimelinePage(
        language: _language,
        onLanguageChanged: _setLanguage,
      ),
    );
  }
}

class TimelinePage extends StatefulWidget {
  const TimelinePage({
    super.key,
    required this.language,
    required this.onLanguageChanged,
  });

  final String language;
  final ValueChanged<String> onLanguageChanged;

  @override
  State<TimelinePage> createState() => _TimelinePageState();
}

class _TimelinePageState extends State<TimelinePage> {
  final ScrollController _scrollController = ScrollController();

  /// Anchors for the season jump links.
  final Map<String, GlobalKey> _seasonKeys = <String, GlobalKey>{
    for (final TimelineSeason season in kTimeline) season.id: GlobalKey(),
  };

  /// Which entries are open, by id. Held here rather than inside the cards so
  /// that scrolling a card out of view and back does not reset it — the list
  /// is lazy and destroys off-screen card state.
  final Set<String> _openEntries = <String>{};

  bool _showBackToTop = false;

  /// Guards against two jump animations fighting each other, and against a
  /// jump overriding the user's own scrolling.
  int _jumpToken = 0;
  bool _userScrolled = false;

  static String _entryId(TimelineSeason season, int index) {
    return '${season.id}-$index';
  }

  static int get _entryCount {
    int total = 0;
    for (final TimelineSeason season in kTimeline) {
      total += season.entries.length;
    }
    return total;
  }

  /// Derived rather than stored, so the button label can never disagree with
  /// what is actually open after the user collapses cards by hand.
  bool get _allExpanded => _openEntries.length == _entryCount;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // Separate show/hide thresholds so trackpad jitter at the boundary does
    // not flicker the button.
    final double offset = _scrollController.offset;
    final bool shouldShow = _showBackToTop ? offset > 620 : offset > 700;
    if (shouldShow != _showBackToTop) {
      setState(() => _showBackToTop = shouldShow);
    }
  }

  void _toggleEntry(String id) {
    setState(() {
      if (!_openEntries.remove(id)) {
        _openEntries.add(id);
      }
    });
  }

  void _toggleExpandAll() {
    setState(() {
      final bool expand = !_allExpanded;
      _openEntries.clear();
      if (expand) {
        for (final TimelineSeason season in kTimeline) {
          for (int i = 0; i < season.entries.length; i++) {
            _openEntries.add(_entryId(season, i));
          }
        }
      }
    });
  }

  /// Scrolls a season into view. The entry lists are lazy, so the first
  /// attempt is computed from *estimated* extents and can land short; each
  /// following pass sees real extents, so repeat until it settles.
  Future<void> _scrollToSeason(String id) async {
    final int token = ++_jumpToken;
    _userScrolled = false;

    for (int attempt = 0; attempt < 4; attempt++) {
      // Bail out if a newer jump started, if the user took over the scroll,
      // or if the page went away.
      if (!mounted || token != _jumpToken || _userScrolled) {
        return;
      }
      final BuildContext? target = _seasonKeys[id]?.currentContext;
      if (target == null || !target.mounted || !_scrollController.hasClients) {
        return;
      }
      final double before = _scrollController.offset;
      await Scrollable.ensureVisible(
        target,
        duration: Duration(milliseconds: attempt == 0 ? 420 : 120),
        curve: Curves.easeInOut,
      );
      await WidgetsBinding.instance.endOfFrame;
      if (!mounted ||
          token != _jumpToken ||
          _userScrolled ||
          !_scrollController.hasClients) {
        return;
      }
      if ((_scrollController.offset - before).abs() < 1) {
        return;
      }
    }
  }

  void _backToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _openMainSite() async {
    await launchUrl(
      Uri.parse('https://chagresinitiative.org'),
      webOnlyWindowName: '_self',
    );
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final bool isMobile = width < Breaks.mobile;
    final String lang = widget.language;

    // Space left over on each side once the reading column is centred.
    final double free = math.max(0, (width - Breaks.contentMax) / 2);
    final bool showPalms = width >= Breaks.palms;

    // Palms take about a tenth of the viewport, but never come within 24px of
    // the reading column.
    final double marginWidth = showPalms
        ? math.min(width * 0.10, free - 24).clamp(90.0, 200.0)
        : 0.0;

    final double sidePad = isMobile ? 18 : 28;

    return Scaffold(
      backgroundColor: Palette.navy,
      floatingActionButton: _showBackToTop
          ? FloatingActionButton.small(
              onPressed: _backToTop,
              backgroundColor: Palette.gold,
              foregroundColor: const Color(0xFF14204A),
              tooltip: Strings.of(lang, 'top'),
              child: const Icon(Icons.arrow_upward, size: 18),
            )
          : null,
      body: Stack(
        children: <Widget>[
          if (showPalms) ...<Widget>[
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: marginWidth,
              child: const _PalmMargin(mirrored: false),
            ),
            Positioned(
              right: 0,
              top: 0,
              bottom: 0,
              width: marginWidth,
              child: const _PalmMargin(mirrored: true),
            ),
          ],
          // The scroll view fills the viewport — the reading column is created
          // by padding the slivers, not by shrinking the scrollable. If it
          // were shrunk, the mouse wheel would do nothing over the margins.
          NotificationListener<UserScrollNotification>(
            onNotification: (UserScrollNotification notification) {
              // Any deliberate user scroll cancels an in-flight jump.
              if (notification.direction != ScrollDirection.idle) {
                _userScrolled = true;
              }
              return false;
            },
            child: CustomScrollView(
              controller: _scrollController,
              slivers: <Widget>[
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: free),
                sliver: SliverToBoxAdapter(
                  child: _Masthead(
                    language: lang,
                    isMobile: isMobile,
                    allExpanded: _allExpanded,
                    onLanguageChanged: widget.onLanguageChanged,
                    onToggleExpandAll: _toggleExpandAll,
                    onOpenMainSite: _openMainSite,
                  ),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: free),
                sliver: SliverAppBar(
                  pinned: true,
                  primary: false,
                  automaticallyImplyLeading: false,
                  backgroundColor: Palette.navy,
                  surfaceTintColor: Colors.transparent,
                  elevation: 0,
                  toolbarHeight: Breaks.barHeight,
                  flexibleSpace: _SeasonJumpBar(
                    language: lang,
                    onJump: _scrollToSeason,
                  ),
                ),
              ),
              for (final TimelineSeason season in kTimeline) ...<Widget>[
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: free),
                  sliver: SliverToBoxAdapter(
                    child: Padding(
                      key: _seasonKeys[season.id],
                      padding: EdgeInsets.fromLTRB(
                        sidePad,
                        Breaks.seasonTopGap,
                        sidePad,
                        22,
                      ),
                      child: _SeasonHeader(
                        season: season,
                        language: lang,
                        isMobile: isMobile,
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    free + sidePad,
                    0,
                    free + sidePad,
                    26,
                  ),
                  sliver: SliverList.builder(
                    itemCount: season.entries.length,
                    itemBuilder: (BuildContext context, int index) {
                      final String id = _entryId(season, index);
                      return _EntryCard(
                        key: ValueKey<String>(id),
                        entry: season.entries[index],
                        language: lang,
                        isMobile: isMobile,
                        isOpen: _openEntries.contains(id),
                        onToggle: () => _toggleEntry(id),
                        isLast: index == season.entries.length - 1,
                      );
                    },
                  ),
                ),
              ],
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: free),
                sliver: SliverToBoxAdapter(
                  child: _Footer(language: lang, isMobile: isMobile),
                ),
              ),
                // Clearance so the floating button never sits on the footer.
                const SliverToBoxAdapter(child: SizedBox(height: 80)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// One palm strip down the side of the page, tinted green and faded toward
/// the reading column so it never competes with the text.
class _PalmMargin extends StatelessWidget {
  const _PalmMargin({required this.mirrored});

  final bool mirrored;

  @override
  Widget build(BuildContext context) {
    const Widget strip = DecoratedBox(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/palms.jpg'),
          fit: BoxFit.cover,
        ),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: <Color>[
              Color(0xBD0C1328),
              Color(0xCC16402E),
              Color(0xFC0C1328),
            ],
            stops: <double>[0.0, 0.42, 1.0],
          ),
        ),
        child: SizedBox.expand(),
      ),
    );

    if (!mirrored) {
      return strip;
    }
    return Transform.scale(scaleX: -1, child: strip);
  }
}

class _Masthead extends StatelessWidget {
  const _Masthead({
    required this.language,
    required this.isMobile,
    required this.allExpanded,
    required this.onLanguageChanged,
    required this.onToggleExpandAll,
    required this.onOpenMainSite,
  });

  final String language;
  final bool isMobile;
  final bool allExpanded;
  final ValueChanged<String> onLanguageChanged;
  final VoidCallback onToggleExpandAll;
  final VoidCallback onOpenMainSite;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        isMobile ? 18 : 28,
        isMobile ? 40 : 56,
        isMobile ? 18 : 28,
        6,
      ),
      child: Column(
        children: <Widget>[
          Image.asset(
            'assets/images/seal.png',
            width: isMobile ? 74 : 88,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 18),
          const Text(
            'CHAGRES INITIATIVE',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              letterSpacing: 3.2,
              fontWeight: FontWeight.w700,
              color: Palette.gold,
            ),
          ),
          const SizedBox(height: 10),
          ShaderMask(
            shaderCallback: (Rect bounds) {
              return const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: <Color>[Palette.goldLight, Palette.gold],
              ).createShader(bounds);
            },
            child: Text(
              Strings.of(language, 'title'),
              textAlign: TextAlign.center,
              style: GoogleFonts.playfairDisplay(
                fontSize: isMobile ? 36 : 52,
                height: 1.1,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 14),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Text(
              Strings.of(language, 'lede'),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 17,
                height: 1.55,
                color: Palette.text,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            Strings.of(language, 'credit'),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 14.5, color: Palette.muted),
          ),
          const SizedBox(height: 24),
          const SizedBox(
            width: 120,
            height: 1,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: <Color>[
                    Colors.transparent,
                    Palette.gold,
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              _PillButton(
                label: Strings.of(language, 'home'),
                icon: Icons.arrow_back,
                onPressed: onOpenMainSite,
                borderColor: const Color(0x7377A7D9),
                fillColor: const Color(0x290051BA),
                textColor: const Color(0xFFCFE2FF),
              ),
              _LanguageToggle(
                language: language,
                onChanged: onLanguageChanged,
              ),
              _PillButton(
                label: Strings.of(
                  language,
                  allExpanded ? 'collapse' : 'expand',
                ),
                icon: allExpanded ? Icons.unfold_less : Icons.unfold_more,
                onPressed: onToggleExpandAll,
                borderColor: const Color(0x6BE0B660),
                fillColor: const Color(0x12E0B660),
                textColor: Palette.goldLight,
              ),
            ],
          ),
          const SizedBox(height: 6),
        ],
      ),
    );
  }
}

class _PillButton extends StatelessWidget {
  const _PillButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    required this.borderColor,
    required this.fillColor,
    required this.textColor,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final Color borderColor;
  final Color fillColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 16, color: textColor),
      label: Text(label),
      style: TextButton.styleFrom(
        foregroundColor: textColor,
        backgroundColor: fillColor,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        textStyle: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
          side: BorderSide(color: borderColor),
        ),
      ),
    );
  }
}

class _LanguageToggle extends StatelessWidget {
  const _LanguageToggle({required this.language, required this.onChanged});

  final String language;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(999),
        side: const BorderSide(color: Color(0x6BE0B660)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          _half('English', 'en'),
          _half('Español', 'es'),
        ],
      ),
    );
  }

  Widget _half(String label, String code) {
    final bool selected = language == code;
    // Ink outside InkWell, so the tap ripple paints above the fill rather
    // than underneath it.
    return Ink(
      color: selected ? Palette.gold : Colors.transparent,
      child: InkWell(
        onTap: () => onChanged(code),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              color: selected ? const Color(0xFF14204A) : Palette.muted,
            ),
          ),
        ),
      ),
    );
  }
}

/// The season links that stay pinned to the top of the viewport while
/// scrolling.
class _SeasonJumpBar extends StatelessWidget {
  const _SeasonJumpBar({required this.language, required this.onJump});

  final String language;
  final ValueChanged<String> onJump;

  @override
  Widget build(BuildContext context) {
    // No SafeArea here: the SliverAppBar is built with primary: false, and
    // the rest of the page ignores the top inset too, so adding one only
    // here would squeeze the buttons out of the 58px bar.
    return Material(
      color: Palette.navy,
      child: Align(
        alignment: Alignment.center,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              for (final TimelineSeason season in kTimeline)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: TextButton(
                    onPressed: () => onJump(season.id),
                    style: TextButton.styleFrom(
                      foregroundColor: Palette.muted,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                    child: Text(
                      season.title.t(language),
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SeasonHeader extends StatelessWidget {
  const _SeasonHeader({
    required this.season,
    required this.language,
    required this.isMobile,
  });

  final TimelineSeason season;
  final String language;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 30,
        vertical: isMobile ? 22 : 26,
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[Palette.green, Palette.navy2],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0x38E0B660)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            season.title.t(language),
            style: GoogleFonts.playfairDisplay(
              fontSize: isMobile ? 25 : 32,
              fontWeight: FontWeight.w600,
              color: Palette.goldLight,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            season.dates.t(language),
            style: const TextStyle(
              fontSize: 14.5,
              letterSpacing: 0.8,
              fontWeight: FontWeight.w600,
              color: Palette.gold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            season.summary.t(language),
            style: const TextStyle(
              fontSize: 16,
              height: 1.6,
              color: Color(0xFFD8E3F5),
            ),
          ),
        ],
      ),
    );
  }
}

/// One dated entry: the timeline rail and dot on the left, an expandable
/// card on the right.
///
/// Stateless on purpose — the open/closed flag lives in the page state, so a
/// card that scrolls out of the lazy list and back comes back as it was.
class _EntryCard extends StatelessWidget {
  const _EntryCard({
    super.key,
    required this.entry,
    required this.language,
    required this.isMobile,
    required this.isOpen,
    required this.onToggle,
    required this.isLast,
  });

  final TimelineEntry entry;
  final String language;
  final bool isMobile;
  final bool isOpen;
  final VoidCallback onToggle;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    // The rail is the left border of this container, so it stretches to the
    // card's height for free — no intrinsic-height pass required.
    final double rail = isMobile ? 24 : 32;
    final double dot = isMobile ? 11 : 13;
    final double pad = isMobile ? 16 : 20;

    final Widget card = Material(
      color: isOpen ? Palette.cardOpen : Palette.card,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: isOpen ? const Color(0x47E0B660) : const Color(0x12FFFFFF),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // The tap target covers the header only. If it wrapped the whole
          // card, clicking a bullet while reading would collapse the entry.
          Semantics(
            button: true,
            expanded: isOpen,
            label: '${entry.date.t(language)} — ${entry.title.t(language)}',
            child: InkWell(
              onTap: onToggle,
              child: Padding(
                padding: EdgeInsets.fromLTRB(pad, 14, pad - 4, 14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            entry.date.t(language).toUpperCase(),
                            style: const TextStyle(
                              fontSize: 12.5,
                              letterSpacing: 1.6,
                              fontWeight: FontWeight.w700,
                              color: Palette.gold,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            entry.title.t(language),
                            style: GoogleFonts.playfairDisplay(
                              fontSize: isMobile ? 18 : 20,
                              height: 1.35,
                              fontWeight: FontWeight.w500,
                              color: Palette.text,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    AnimatedRotation(
                      turns: isOpen ? 0.5 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: const Icon(
                        Icons.keyboard_arrow_down,
                        color: Palette.gold,
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 200),
            sizeCurve: Curves.easeInOut,
            crossFadeState:
                isOpen ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            firstChild: const SizedBox(width: double.infinity, height: 0),
            secondChild: _EntryBody(
              entry: entry,
              language: language,
              pad: pad,
            ),
          ),
        ],
      ),
    );

    return Container(
      padding: EdgeInsets.only(left: rail),
      decoration: const BoxDecoration(
        border: Border(
          left: BorderSide(color: Color(0x59E0B660), width: 2),
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Padding(
            padding: EdgeInsets.only(bottom: isLast ? 0 : 14),
            child: card,
          ),
          Positioned(
            // Container puts the 2px border outside its padding, so the rail
            // is centred at x = 1 and the Stack starts at x = rail + 2.
            left: -(rail + 1) - dot / 2,
            top: isMobile ? 26 : 30,
            child: Container(
              width: dot,
              height: dot,
              decoration: BoxDecoration(
                color: Palette.gold,
                shape: BoxShape.circle,
                border: Border.all(color: Palette.navy, width: 2),
                boxShadow: const <BoxShadow>[
                  BoxShadow(
                    color: Color(0x2EE0B660),
                    blurRadius: 0,
                    spreadRadius: 3,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EntryBody extends StatelessWidget {
  const _EntryBody({
    required this.entry,
    required this.language,
    required this.pad,
  });

  final TimelineEntry entry;
  final String language;
  final double pad;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(pad, 0, pad, pad),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Divider(height: 1, thickness: 1, color: Color(0x12FFFFFF)),
          const SizedBox(height: 14),
          if (entry.institutions != null)
            _MetaLine(
              label: Strings.of(language, 'institutions'),
              value: entry.institutions!.t(language),
            ),
          if (entry.participants != null)
            _MetaLine(
              label: Strings.of(language, 'participants'),
              value: entry.participants!.t(language),
            ),
          for (final Bi point in entry.points)
            _Bullet(text: point.t(language)),
        ],
      ),
    );
  }
}

class _MetaLine extends StatelessWidget {
  const _MetaLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      // Text.rich rather than RichText: RichText ignores the ambient text
      // scaler, so these lines would not grow with browser font settings.
      child: Text.rich(
        TextSpan(
          style: const TextStyle(
            fontSize: 15,
            height: 1.55,
            color: Palette.muted,
          ),
          children: <InlineSpan>[
            TextSpan(
              text: '$label: ',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                letterSpacing: 0.3,
                color: Palette.blueLight,
              ),
            ),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Padding(
            padding: EdgeInsets.only(top: 9, right: 10, left: 2),
            child: SizedBox(
              width: 5,
              height: 5,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Palette.gold,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 16,
                height: 1.6,
                color: Palette.body,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({required this.language, required this.isMobile});

  final String language;
  final bool isMobile;

  Future<void> _open(String url) async {
    await launchUrl(Uri.parse(url));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(
        isMobile ? 18 : 28,
        20,
        isMobile ? 18 : 28,
        0,
      ),
      padding: const EdgeInsets.symmetric(vertical: 32),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0x14FFFFFF))),
      ),
      child: Column(
        children: <Widget>[
          Text(
            'CHAGRES INITIATIVE',
            textAlign: TextAlign.center,
            style: GoogleFonts.playfairDisplay(
              fontSize: 13,
              letterSpacing: 3.2,
              color: Palette.gold,
            ),
          ),
          const SizedBox(height: 10),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              Strings.of(language, 'lede'),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14.5,
                height: 1.55,
                color: Palette.muted,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 6,
            children: <Widget>[
              TextButton(
                onPressed: () => _open('https://chagresinitiative.org'),
                style: TextButton.styleFrom(
                  foregroundColor: Palette.blueLight,
                ),
                child: const Text('chagresinitiative.org'),
              ),
              TextButton(
                onPressed: () => _open('mailto:chagresinitiative@ku.edu'),
                style: TextButton.styleFrom(
                  foregroundColor: Palette.blueLight,
                ),
                child: const Text('chagresinitiative@ku.edu'),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            Strings.of(language, 'updated'),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, color: Color(0x8FAEBACE)),
          ),
        ],
      ),
    );
  }
}
