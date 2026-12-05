import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/providers/kitchen_providers.dart';
import '../../../core/routes/app_router.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/filter_sheet.dart';
import 'kistcher_assets.dart';
import 'kistcher_glass.dart';
import '../../../core/widgets/app_toast.dart';

/// Figma Kitchen Search — exact scaffold gradient + glass result cards.
class KistcherSearchScreen extends ConsumerStatefulWidget {
  const KistcherSearchScreen({super.key, this.initialQuery = ''});

  final String initialQuery;

  @override
  ConsumerState<KistcherSearchScreen> createState() =>
      _KistcherSearchScreenState();
}

class _KistcherSearchScreenState extends ConsumerState<KistcherSearchScreen> {
  /// Figma Linear fill stops (exact):
  /// 0%  #FFFCA1 @ 82%
  /// 100% #FFFFFF @ 100%
  static const _gradYellow = Color(0xFFFFFCA1);

  /// Chip fill (mustard from Figma)
  static const _chipYellow = Color(0xFFF8D149);

  late final TextEditingController _controller;
  final _focus = FocusNode();

  /// Filter chips come from GET /api/kitchen/filters; tap to toggle.
  final Set<String> _activeChips = {};
  bool _searching = false;

  List<_SearchResult> _results = const [];
  Timer? _debounce;
  int _seq = 0;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialQuery);
    _runSearch(widget.initialQuery);
  }

  /// Search while typing (short pause so we do not call the API per key).
  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(
      const Duration(milliseconds: 400),
      () => _runSearch(value),
    );
  }

  Future<void> _runSearch(String query) async {
    final trimmed = query.trim();
    final seq = ++_seq;
    setState(() => _searching = true);
    try {
      final repo = ref.read(kitchenRepositoryProvider);
      // Empty search box: show every restaurant (GET /api/kitchen/restaurants).
      final rows = trimmed.isEmpty && _activeChips.isEmpty
          ? await repo.fetchRestaurants()
          : await repo.search(trimmed, filters: _activeChips.toList());
      if (!mounted || seq != _seq) return;
      if (!mounted) return;
      // Same Veg / Non-Veg / All choice as the Kitchen home.
      final vegDefault =
          ref.read(kitchenHomeProvider).valueOrNull?.vegOnlyDefault ?? false;
      final diet =
          ref.read(kitchenDietProvider) ??
          (vegDefault ? KitchenDiet.veg : KitchenDiet.all);
      setState(() {
        _searching = false;
        _results = rows
            .where((item) => kitchenDietAllows(diet, item.isVeg))
            .map(
              (item) => _SearchResult(
                id: item.id,
                image: item.imageUrl,
                name: item.name,
                categories: item.cuisines.join(' | '),
                priceRange: item.priceRange.isNotEmpty
                    ? '₹${item.priceRange}'
                    : (item.deliveryFee.isEmpty ? '' : '₹${item.deliveryFee}'),
                rating: item.rating,
                mins: item.etaMins.isEmpty ? '' : '${item.etaMins} mins',
              ),
            )
            .toList();
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _searching = false;
        _results = const [];
      });
      showAppToast(context, e);
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomPad = MediaQuery.paddingOf(context).bottom;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        // White base so #FFFCA1@82% composites exactly like Figma
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      _gradYellow.withValues(alpha: 0.82),
                      const Color(0xFFFFFFFF),
                    ],
                    stops: const [0.0, 1.0],
                  ),
                ),
              ),
            ),
            SafeArea(
              bottom: false,
              child: Column(
                children: [
                  _buildTopBar(),
                  _buildChips(),
                  if (_searching)
                    const Padding(
                      padding: EdgeInsets.all(24),
                      child: CircularProgressIndicator(),
                    )
                  else if (_results.isEmpty &&
                      (_controller.text.trim().isNotEmpty ||
                          _activeChips.isNotEmpty))
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        'No restaurants or dishes found. Try another word.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  Expanded(
                    child: ListView.separated(
                      padding: EdgeInsets.fromLTRB(16, 4, 16, 100 + bottomPad),
                      physics: const BouncingScrollPhysics(),
                      itemCount: _results.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 14),
                      itemBuilder: (context, i) =>
                          _SearchResultCard(result: _results[i]),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 10 + (bottomPad > 0 ? bottomPad * 0.35 : 4),
              child: const _KitchenBottomNav(activeIndex: 0),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 10),
      child: Row(
        children: [
          _RoundIconBtn(
            onTap: () => context.pop(),
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 16,
              color: Colors.black87,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.92),
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(Icons.search, size: 20, color: Colors.grey.shade500),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      focusNode: _focus,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF2A2A2A),
                      ),
                      cursorColor: _chipYellow,
                      textInputAction: TextInputAction.search,
                      onSubmitted: _runSearch,
                      onChanged: _onChanged,
                      decoration: InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        focusedErrorBorder: InputBorder.none,
                        hintText: 'Search for burger',
                        hintStyle: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFF9E9E9E),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          Stack(
            clipBehavior: Clip.none,
            children: [
              _RoundIconBtn(
                onTap: () async {
                  final chips =
                      ref.read(kitchenFilterChipsProvider).valueOrNull ??
                      const <String>[];
                  final picked = await showChipFilterSheet(
                    context,
                    title: 'Filters',
                    options: chips,
                    multi: true,
                    accent: Colors.black,
                    selected: {
                      for (var i = 0; i < chips.length; i++)
                        if (_activeChips.contains(chips[i])) i,
                    },
                  );
                  if (picked == null || !mounted) return;
                  setState(() {
                    _activeChips
                      ..clear()
                      ..addAll(picked.map((i) => chips[i]));
                  });
                  _runSearch(_controller.text);
                },
                child: const Icon(
                  Icons.tune_rounded,
                  size: 20,
                  color: Colors.black87,
                ),
              ),
              Positioned(
                right: 4,
                top: 4,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: _chipYellow,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChips() {
    final chips = ref.watch(kitchenFilterChipsProvider).valueOrNull ?? const [];
    if (chips.isEmpty) return const SizedBox(height: 4);

    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
        itemCount: chips.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final chip = chips[i];
          final active = _activeChips.contains(chip);
          return GestureDetector(
            onTap: () {
              setState(() {
                if (!_activeChips.remove(chip)) _activeChips.add(chip);
              });
              _runSearch(_controller.text);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                color: active ? _chipYellow : Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: _chipYellow),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    chip,
                    style: GoogleFonts.poppins(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  if (active) ...[
                    const SizedBox(width: 6),
                    const Icon(Icons.close, size: 15, color: Colors.black),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _RoundIconBtn extends StatelessWidget {
  const _RoundIconBtn({required this.child, required this.onTap});

  final Widget child;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.92),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }
}

class _SearchResult {
  const _SearchResult({
    required this.id,
    required this.image,
    required this.name,
    required this.categories,
    required this.priceRange,
    required this.rating,
    required this.mins,
  });

  final String id;
  final String image;
  final String name;
  final String categories;
  final String priceRange;
  final String rating;
  final String mins;
}

class _SearchResultCard extends StatelessWidget {
  const _SearchResultCard({required this.result});

  final _SearchResult result;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(
        AppRouter.kistcherRestaurant,
        extra: {
          'id': result.id,
          'name': result.name,
          'subtitle': result.categories,
          'image': result.image,
        },
      ),
      child: Container(
        height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            fit: StackFit.expand,
            children: [
              AppImage(
                path: result.image,
                fit: BoxFit.cover,
                width: double.infinity,
                height: 200,
              ),
              // Bottom fade into glass
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: 110,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.45),
                      ],
                    ),
                  ),
                ),
              ),
              // Rating — top left
              Positioned(
                left: 12,
                top: 12,
                child: KistcherGlassPill(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        size: 14,
                        color: Color(0xFFFFD600),
                      ),
                      const SizedBox(width: 3),
                      Text(
                        result.rating,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Time — top right
              Positioned(
                right: 12,
                top: 12,
                child: KistcherGlassPill(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.schedule, size: 13, color: Colors.white),
                      const SizedBox(width: 4),
                      Text(
                        result.mins,
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Frosted info bar — Figma glass bottom
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(24),
                  ),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.28),
                        border: Border(
                          top: BorderSide(
                            color: Colors.white.withValues(alpha: 0.12),
                          ),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  result.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.poppins(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  result.categories,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.poppins(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white.withValues(alpha: 0.88),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Price Range from',
                                style: GoogleFonts.poppins(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white70,
                                ),
                              ),
                              Text(
                                result.priceRange,
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Free Delivery',
                                style: GoogleFonts.poppins(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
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
            ],
          ),
        ),
      ),
    );
  }
}

class _KitchenBottomNav extends StatelessWidget {
  const _KitchenBottomNav({required this.activeIndex});

  final int activeIndex;

  static const _tabs = [
    KistcherAssets.navHome,
    KistcherAssets.navCutlery,
    KistcherAssets.navHeart,
    KistcherAssets.navCart,
    KistcherAssets.navProfile,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.22),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF2A2A2A).withValues(alpha: 0.92),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(_tabs.length, (i) {
              final active = activeIndex == i;
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  if (i == 0) context.go(AppRouter.kistcherHome);
                },
                child: SizedBox(
                  width: 56,
                  height: 56,
                  child: Center(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: active ? 46 : 34,
                      height: active ? 46 : 34,
                      decoration: BoxDecoration(
                        color: active
                            ? Colors.white.withValues(alpha: 0.12)
                            : Colors.transparent,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Image.asset(
                        _tabs[i],
                        width: active ? 24 : 22,
                        height: active ? 24 : 22,
                        color: Colors.white,
                        colorBlendMode: BlendMode.srcIn,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.circle,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
