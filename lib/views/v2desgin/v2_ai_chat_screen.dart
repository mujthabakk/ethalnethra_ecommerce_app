import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/models/catalog/catalog_product.dart';
import '../../core/providers/favorites_providers.dart';
import '../../core/utils/auth_guard.dart';
import '../../core/utils/cart_actions.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../../core/providers/cart_providers.dart';
import '../../core/providers/catalog_providers.dart';
import '../../core/repositories/content_repository.dart';
import '../../core/providers/location_user_providers.dart';
import '../../core/widgets/app_network_image.dart';
import 'v2_assets.dart';

import '../../core/widgets/app_toast.dart';

/// Figma Ethal Assistant — replies and products come from the API.
class V2AiChatScreen extends ConsumerStatefulWidget {
  const V2AiChatScreen({super.key, this.userName = 'Sam'});

  final String userName;

  @override
  ConsumerState<V2AiChatScreen> createState() => _V2AiChatScreenState();
}

class _V2AiChatScreenState extends ConsumerState<V2AiChatScreen> {
  static const _green = Color(0xFF0E5A03);
  static const _bg = Color(0xFFF8FFF6);
  static const _userBubble = Color(0xFFD1E0CF);

  final _controller = TextEditingController();
  final _focus = FocusNode();
  final _speech = SpeechToText();
  final _scroll = ScrollController();

  bool _speechReady = false;
  bool _listening = false;
  bool _pulseUp = true;
  String _partial = '';

  final List<_ChatMsg> _messages = [];

  List<String> get _suggestions =>
      ref.watch(aiSuggestionsProvider).valueOrNull ?? const <String>[];

  /// API numbers may arrive as 85, 85.0 or "85.00".
  static num _num(dynamic v) =>
      v is num ? v : num.tryParse('${v ?? ''}'.replaceAll(',', '')) ?? 0;

  List<_ChatProduct> _cardsFromMaps(List<Map<String, dynamic>> raw) {
    return raw
        .map(
          (item) => _ChatProduct(
            id: '${item['id'] ?? item['product_id'] ?? ''}',
            discount: _num(item['discount_percentage']).round(),
            canInstant: item['instant_order_available'] != false,
            canPreorder: item['preorder_available'] == true,
            image: (item['image_url'] ?? item['imageUrl'] ?? '').toString(),
            name: (item['name'] ?? item['title'] ?? 'Product').toString(),
            weight: (item['weight'] ?? '').toString(),
            price: _num(
              item['display_price'] ?? item['selling_price'] ?? item['price'],
            ).round(),
            oldPrice: _num(
              item['old_price'] ?? item['mrp'] ?? item['price'],
            ).round(),
            unit: (item['category'] ?? '').toString(),
            bg: const Color(0xFFF4F7EF),
          ),
        )
        .toList();
  }

  @override
  void initState() {
    super.initState();
    _initSpeech();
  }

  Future<void> _initSpeech() async {
    try {
      final ok = await _speech.initialize(
        onStatus: (s) {
          if (s == 'done' || s == 'notListening') {
            if (mounted) setState(() => _listening = false);
          }
        },
        onError: (_) {
          if (mounted) setState(() => _listening = false);
        },
      );
      if (mounted) setState(() => _speechReady = ok);
    } catch (_) {
      if (mounted) setState(() => _speechReady = false);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    _scroll.dispose();
    _speech.stop();
    super.dispose();
  }

  Future<void> _toggleListen() async {
    if (_listening) {
      await _speech.stop();
      setState(() => _listening = false);
      if (_partial.trim().isNotEmpty) {
        _controller.text = _partial.trim();
        _controller.selection = TextSelection.collapsed(
          offset: _controller.text.length,
        );
      }
      return;
    }

    final mic = await Permission.microphone.request();
    if (!mic.isGranted) {
      if (!mounted) return;
      showAppToast(
        context,
        'Microphone permission is required for voice.',
        type: ToastType.error,
      );
      return;
    }

    if (!_speechReady) {
      await _initSpeech();
    }
    if (!_speechReady) {
      if (!mounted) return;
      showAppToast(
        context,
        'Speech recognition unavailable on this device.',
        type: ToastType.success,
      );
      return;
    }

    setState(() {
      _listening = true;
      _partial = '';
    });

    await _speech.listen(
      onResult: _onSpeechResult,
      listenOptions: SpeechListenOptions(
        listenFor: const Duration(seconds: 30),
        pauseFor: const Duration(seconds: 3),
        partialResults: true,
        localeId: 'en_IN',
        cancelOnError: true,
        listenMode: ListenMode.confirmation,
      ),
    );
  }

  void _onSpeechResult(SpeechRecognitionResult result) {
    setState(() {
      _partial = result.recognizedWords;
      _controller.text = _partial;
      _controller.selection = TextSelection.collapsed(
        offset: _controller.text.length,
      );
    });
    if (result.finalResult) {
      setState(() => _listening = false);
      // Spoken request: send it right away through the voice API.
      if (_partial.trim().isNotEmpty) _send(_partial.trim(), true);
    }
  }

  static const _stopWords = {
    'i',
    'need',
    'want',
    'some',
    'and',
    'the',
    'a',
    'an',
    'to',
    'for',
    'of',
    'me',
    'my',
    'please',
    'buy',
    'get',
    'show',
    'give',
    'with',
    'kg',
    'g',
    'gm',
    'ml',
    'l',
    'litre',
    'liter',
    'packet',
    'pack',
    'can',
    'you',
    'find',
    'add',
    'cart',
    'order',
    'is',
    'are',
    'any',
    'have',
    'do',
    'what',
    'in',
  };

  /// Store search for a sentence: whole text first, then each keyword
  /// ("I need rice and milk" → rice, milk), merged without duplicates.
  Future<List<CatalogProduct>> _searchKeywords(String text) async {
    final repo = ref.read(catalogRepositoryProvider);
    final out = <CatalogProduct>[];
    final seen = <String>{};
    void addAll(List<CatalogProduct> list) {
      for (final p in list) {
        if (seen.add(p.id)) out.add(p);
      }
    }

    addAll((await repo.fetchProducts(search: text, limit: 6)).products);
    final words = text
        .toLowerCase()
        .split(RegExp(r'[^a-z\u0D00-\u0D7F]+'))
        .where((w) => w.length > 2 && !_stopWords.contains(w))
        .toSet()
        .take(6);
    for (final w in words) {
      if (out.length >= 12) break;
      try {
        addAll((await repo.fetchProducts(search: w, limit: 4)).products);
      } catch (_) {}
    }
    return out.take(12).toList();
  }

  /// "rice, milk, 2 kg tomato" or one item per line = a shopping list.
  static bool _isList(String t) =>
      t.contains(',') || t.contains('\n') || t.contains(';');

  /// Adds the top match of every list line in one call
  /// (POST /api/ai/shopping-list/add-selected).
  Future<void> _addAll(_ChatMsg m) async {
    if (m.picks.isEmpty) return;
    if (!await ensureLoggedIn(context, ref)) return;
    try {
      final msg = await ref
          .read(contentRepositoryProvider)
          .aiAddSelected(m.picks);
      ref.invalidate(cartNotifierProvider);
      if (!mounted) return;
      showAppToast(
        context,
        msg.isNotEmpty ? msg : '${m.picks.length} items added to your cart',
      );
    } catch (e) {
      if (mounted) showAppToast(context, e);
    }
  }

  Future<void> _send([String? preset, bool voice = false]) async {
    final text = (preset ?? _controller.text).trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(_ChatMsg(text: text, isUser: true));
      _controller.clear();
      _partial = '';
      _listening = false;
    });
    _speech.stop();
    _focus.unfocus();

    String reply = '';
    var cards = <_ChatProduct>[];
    var picks = <String>[];
    final repo = ref.read(contentRepositoryProvider);
    try {
      // Voice → /api/ai/voice; typed list → shopping-list/build-cart;
      // anything else → /api/ai/chat. Falls back to chat if empty.
      AiChatResult ai = const AiChatResult(reply: '');
      if (voice || _isList(text)) {
        try {
          ai = voice ? await repo.aiVoice(text) : await repo.aiBuildCart(text);
        } catch (_) {}
      }
      if (ai.products.isEmpty && ai.reply.isEmpty) {
        ai = await repo.sendAiMessage(text);
      }
      reply = ai.reply;
      cards = _cardsFromMaps(ai.products.take(12).toList());
      picks = [
        for (final g in ai.groups)
          if (g.products.isNotEmpty)
            '${g.products.first['id'] ?? g.products.first['product_id'] ?? ''}',
      ].where((id) => id.isNotEmpty).toList();
      if (ai.groups.length > 1 && reply.isEmpty) {
        reply =
            'I found matches for ${ai.groups.length} items on your list. '
            'Pick the ones you like, or add the best match of each.';
      }
    } catch (e) {
      // Guests get 401 from /api/ai/chat: fall back to the store search
      // quietly instead of showing "Unauthenticated".
      final msg = e.toString();
      if (!msg.toLowerCase().contains('unauthenticated') &&
          !msg.contains('401')) {
        reply = msg;
      }
    }

    if (reply.isEmpty || cards.isEmpty) {
      try {
        final products = await _searchKeywords(text);
        if (cards.isEmpty) {
          cards = products
              .map(
                (item) => _ChatProduct(
                  id: item.id,
                  discount: item.hasDiscount
                      ? item.discountPercentage.round()
                      : 0,
                  canInstant: item.instantOrderAvailable,
                  canPreorder: item.preorderAvailable,
                  image: item.imageUrl,
                  name: item.name,
                  weight: item.weight,
                  price: item.displayPrice.round(),
                  oldPrice: item.price.round(),
                  unit: item.category,
                  bg: const Color(0xFFF4F7EF),
                ),
              )
              .toList();
        }
        if (reply.isEmpty) {
          reply = cards.isEmpty
              ? 'No matching products right now.'
              : 'Here are products from the store that match your request.';
        }
      } catch (e) {
        reply = reply.isEmpty ? e.toString() : reply;
      }
    }

    if (!mounted) return;
    setState(() {
      _messages.add(
        _ChatMsg(
          text: reply,
          isUser: false,
          products: cards.isEmpty ? null : cards,
          picks: picks,
        ),
      );
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final bottomPad = MediaQuery.paddingOf(context).bottom;
    final showEmpty = _messages.isEmpty;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: _bg,
        body: Stack(
          children: [
            SafeArea(
              child: Column(
                children: [
                  _buildHeader(),
                  Expanded(child: showEmpty ? _buildEmpty() : _buildChat()),
                  if (showEmpty) _buildSuggestions(),
                  _buildInputBar(bottomPad),
                ],
              ),
            ),
            if (_listening) Positioned.fill(child: _buildListening()),
          ],
        ),
      ),
    );
  }

  /// Full-screen "Listening" view while the mic is on.
  Widget _buildListening() {
    return Material(
      color: Colors.black.withValues(alpha: 0.82),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 40, 24, 32),
          child: Column(
            children: [
              Text(
                'Listening…',
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Say what you want to buy, e.g. "1 kg tomatoes and milk"',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(fontSize: 13, color: Colors.white70),
              ),
              const Spacer(),
              TweenAnimationBuilder<double>(
                // Flip the target each time so the mic keeps pulsing.
                tween: Tween(begin: 1, end: _pulseUp ? 1.15 : 0.9),
                duration: const Duration(milliseconds: 700),
                curve: Curves.easeInOut,
                onEnd: () {
                  if (mounted && _listening) {
                    setState(() => _pulseUp = !_pulseUp);
                  }
                },
                builder: (context, scale, child) =>
                    Transform.scale(scale: scale, child: child),
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _green,
                    boxShadow: [
                      BoxShadow(
                        color: _green.withValues(alpha: 0.6),
                        blurRadius: 40,
                        spreadRadius: 10,
                      ),
                    ],
                  ),
                  child: const Icon(Icons.mic, size: 54, color: Colors.white),
                ),
              ),
              const SizedBox(height: 32),
              ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 60),
                child: Text(
                  _partial.isEmpty ? '…' : _partial,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white54),
                        minimumSize: const Size.fromHeight(48),
                      ),
                      onPressed: () async {
                        await _speech.cancel();
                        _controller.clear();
                        if (mounted) setState(() => _listening = false);
                      },
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: _green,
                        minimumSize: const Size.fromHeight(48),
                      ),
                      onPressed: _toggleListen,
                      child: const Text('Done'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.pop(),
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 16,
                color: Colors.black,
              ),
            ),
          ),
          Expanded(
            child: Text(
              'Ethal Assistant',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ),
          const SizedBox(width: 42),
        ],
      ),
    );
  }

  Widget _buildEmpty() {
    return Column(
      children: [
        const Spacer(flex: 2),
        Image.asset(
          V2Assets.aiOrb,
          width: 200,
          height: 200,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => Container(
            width: 160,
            height: 160,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [Color(0xFF7CB342), Color(0xFF0E5A03)],
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Text.rich(
            TextSpan(
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.black,
                height: 1.35,
              ),
              children: [
                TextSpan(
                  text: 'Hey ${widget.userName}, ',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: _green,
                  ),
                ),
                const TextSpan(text: 'what are you looking for today ?'),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const Spacer(flex: 3),
      ],
    );
  }

  Widget _buildChat() {
    return ListView.builder(
      controller: _scroll,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      itemCount: _messages.length,
      itemBuilder: (context, i) {
        final m = _messages[i];
        if (m.isUser) {
          return Align(
            alignment: Alignment.centerRight,
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              constraints: BoxConstraints(
                maxWidth: MediaQuery.sizeOf(context).width * 0.78,
              ),
              decoration: BoxDecoration(
                color: _userBubble,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                m.text,
                style: GoogleFonts.poppins(
                  fontSize: 13.5,
                  height: 1.35,
                  color: Colors.black87,
                ),
              ),
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.sizeOf(context).width * 0.85,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Text(
                  m.text,
                  style: GoogleFonts.poppins(
                    fontSize: 13.5,
                    height: 1.35,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
            if (m.picks.length > 1)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: ElevatedButton.icon(
                  onPressed: () => _addAll(m),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _green,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  icon: const Icon(Icons.add_shopping_cart_rounded, size: 18),
                  label: Text(
                    'Add all ${m.picks.length} items to cart',
                    style: GoogleFonts.poppins(fontSize: 13),
                  ),
                ),
              ),
            if (m.products != null) ...[
              _ProductGrid(products: m.products!),
              const SizedBox(height: 8),
            ],
          ],
        );
      },
    );
  }

  Widget _buildSuggestions() {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
        itemCount: _suggestions.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          return GestureDetector(
            onTap: () => _send(_suggestions[i]),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE5E5E5)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 6,
                  ),
                ],
              ),
              child: Text(
                _suggestions[i],
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInputBar(double bottomPad) {
    return Padding(
      padding: EdgeInsets.fromLTRB(14, 0, 14, 10 + bottomPad * 0.35),
      child: Container(
        height: 56,
        padding: const EdgeInsets.fromLTRB(6, 4, 6, 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 12,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: Color(0xFFF2F2F2),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.add, size: 22, color: Colors.black87),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: _controller,
                focusNode: _focus,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _send(),
                style: GoogleFonts.poppins(fontSize: 14, color: Colors.black),
                decoration: InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  hintText: 'Ask me anything....',
                  hintStyle: GoogleFonts.poppins(
                    fontSize: 14,
                    color: const Color(0xFFB0B0B0),
                  ),
                ),
              ),
            ),
            // Figma: the round green button is the voice button; once the
            // user types it turns into Send.
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: _controller,
              builder: (context, value, _) {
                final hasText = value.text.trim().isNotEmpty;
                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: hasText ? () => _send() : _toggleListen,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: _listening && !hasText
                          ? const Color(0xFFE53935)
                          : _green,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 160),
                      child: hasText
                          ? const Icon(
                              Icons.send_rounded,
                              key: ValueKey('send'),
                              size: 20,
                              color: Colors.white,
                            )
                          : Icon(
                              _listening ? Icons.stop_rounded : Icons.mic,
                              key: ValueKey('mic$_listening'),
                              size: 22,
                              color: Colors.white,
                            ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatMsg {
  const _ChatMsg({
    required this.text,
    required this.isUser,
    this.products,
    this.picks = const [],
  });
  final String text;
  final bool isUser;
  final List<_ChatProduct>? products;

  /// Best product id for each shopping-list line ("Add all" button).
  final List<String> picks;
}

class _ChatProduct {
  const _ChatProduct({
    this.id = '',
    this.discount = 0,
    this.canInstant = true,
    this.canPreorder = false,
    required this.image,
    required this.name,
    required this.weight,
    required this.price,
    required this.oldPrice,
    required this.unit,
    required this.bg,
  });

  final String id;

  /// `discount_percentage` (0 = no badge).
  final int discount;
  final bool canInstant;
  final bool canPreorder;
  final String image;
  final String name;
  final String weight;
  final int price;
  final int oldPrice;
  final String unit;
  final Color bg;
}

class _ProductGrid extends StatelessWidget {
  const _ProductGrid({required this.products});

  final List<_ChatProduct> products;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 0.58,
        ),
        itemBuilder: (context, i) => _ChatProductCard(product: products[i]),
      ),
    );
  }
}

class _ChatProductCard extends ConsumerStatefulWidget {
  const _ChatProductCard({required this.product});

  final _ChatProduct product;

  @override
  ConsumerState<_ChatProductCard> createState() => _ChatProductCardState();
}

class _ChatProductCardState extends ConsumerState<_ChatProductCard> {
  static const _green = Color(0xFF0E5A03);
  static const _yellow = Color(0xFFFFD600);

  bool get _liked {
    final favs = ref.watch(favoritesNotifierProvider).valueOrNull;
    return favs != null && favoriteIdsContain(favs, widget.product.id);
  }

  Future<void> _toggleLike() async {
    final id = widget.product.id;
    if (id.isEmpty) return;
    if (!await ensureLoggedIn(context, ref)) return;
    try {
      await ref.read(favoritesNotifierProvider.notifier).toggleFavorite(id);
    } catch (e) {
      if (mounted) await showCartOrAuthError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    return Container(
      decoration: BoxDecoration(
        color: p.bg,
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 5,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: AppImage(path: p.image, fit: BoxFit.cover),
                  ),
                ),
                if (p.discount > 0)
                  Positioned(
                    left: 14,
                    top: 14,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE53935),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${p.discount} % OFF',
                        style: GoogleFonts.poppins(
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                Positioned(
                  right: 14,
                  top: 14,
                  child: GestureDetector(
                    onTap: _toggleLike,
                    child: Icon(
                      Icons.favorite,
                      size: 18,
                      color: _liked
                          ? const Color(0xFFE53935)
                          : Colors.grey.shade400,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 6,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          p.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      Text(
                        p.weight,
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  '₹ ${p.price}',
                                  style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black,
                                  ),
                                ),
                                if (p.oldPrice > p.price) ...[
                                  const SizedBox(width: 4),
                                  Text(
                                    '₹ ${p.oldPrice}',
                                    style: GoogleFonts.poppins(
                                      fontSize: 10,
                                      color: Colors.grey.shade500,
                                      decoration: TextDecoration.lineThrough,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            Text(
                              p.unit,
                              style: GoogleFonts.poppins(
                                fontSize: 9.5,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: _green, width: 1.4),
                          color: Colors.white,
                        ),
                        child: const Icon(Icons.add, size: 14, color: _green),
                      ),
                    ],
                  ),
                  const Spacer(),
                  if (p.canInstant)
                    SizedBox(
                      width: double.infinity,
                      height: 26,
                      child: ElevatedButton(
                        onPressed: () => addProductToCart(
                          context,
                          ref,
                          p.id,
                          preorder: false,
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _green,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(0, 26),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          'Instant Order',
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  if (p.canInstant && p.canPreorder) const SizedBox(height: 5),
                  if (p.canPreorder)
                    SizedBox(
                      width: double.infinity,
                      height: 26,
                      child: ElevatedButton(
                        onPressed: () => addProductToCart(
                          context,
                          ref,
                          p.id,
                          preorder: true,
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _yellow,
                          foregroundColor: Colors.black,
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(0, 26),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          'Pre - order',
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                      ),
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
