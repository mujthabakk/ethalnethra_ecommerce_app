import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/models/user/user_address_models.dart';
import '../../../../core/models/user/user_details_models.dart';
import '../../../../core/providers/auth_providers.dart';
import '../../../../core/utils/session_refresh.dart';
import '../../../../core/providers/location_user_providers.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/utils/invite.dart';
import '../../kistcher/kistcher_assets.dart';
import '../service_widgets.dart';
import 'account_widgets.dart';

bool _loggedIn(WidgetRef ref) {
  final token = ref.read(authStorageProvider).token;
  return token != null && token.isNotEmpty;
}

String _initials(String name) {
  final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
  if (parts.isEmpty) return '?';
  return parts.take(2).map((p) => p[0].toUpperCase()).join();
}

/// Round avatar: initials on blue (the API has no profile photo yet).
class _Avatar extends StatelessWidget {
  const _Avatar({
    required this.name,
    required this.size,
    this.badge,
    this.url = '',
    this.colors,
  });

  /// Avatar gradient (light → dark); section accent when null.
  final List<Color>? colors;

  /// avatar_url from GET /api/user/details; initials when empty.
  final String url;
  final String name;
  final double size;
  final Widget? badge;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: size,
            height: size,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: colors ?? [AccountColors.light, AccountColors.blue],
              ),
            ),
            child: Text(
              _initials(name),
              style: servicePoppins(
                size: size * 0.34,
                weight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
          if (url.startsWith('http'))
            ClipOval(
              child: Image.network(
                url,
                width: size,
                height: size,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const SizedBox.shrink(),
              ),
            ),
          if (badge != null) Positioned(right: 0, bottom: 2, child: badge!),
        ],
      ),
    );
  }
}

// ───────────────────────────── Profile ─────────────────────────────

/// One menu row: icon, title, subtitle, action.
class ProfileMenuEntry {
  const ProfileMenuEntry(this.icon, this.title, this.subtitle, this.onTap);

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
}

/// Shared profile page: avatar + Edit Profile, Refer & Earn, "For you"
/// and "Support & Info" cards. Used by Services, Mart and Kitchen.
class ProfileLayout extends ConsumerWidget {
  const ProfileLayout({
    super.key,
    required this.theme,
    required this.forYou,
    required this.support,
    required this.fallbackBack,
    this.onBack,
    this.bottomInset = 0,
  });

  final ProfileTheme theme;
  final List<ProfileMenuEntry> forYou;

  /// Support rows; Log Out is appended automatically when logged in.
  final List<ProfileMenuEntry> support;

  /// Route to open when there is nothing to pop.
  final String fallbackBack;

  /// Overrides the back button (Kitchen shell tab).
  final VoidCallback? onBack;

  /// Extra scroll padding for an overlaid nav bar.
  final double bottomInset;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loggedIn = _loggedIn(ref);
    final user = loggedIn ? ref.watch(userDetailsProvider).valueOrNull : null;
    final name = user?.displayName ?? '';
    final email = (user?.email ?? '').trim();
    final t = theme;
    // Sub-screens (Edit Profile, Rewards, Addresses…) follow this palette.
    AccountColors.use(t);

    void openEdit() => context.push(
      loggedIn ? AppRouter.serviceEditProfile : AppRouter.v2Login,
    );

    final body = RefreshIndicator(
      color: t.accent,
      onRefresh: () async => ref.invalidate(userDetailsProvider),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        padding: EdgeInsets.fromLTRB(
          22,
          8,
          22,
          28 + MediaQuery.paddingOf(context).bottom + bottomInset,
        ),
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: openEdit,
                child: _Avatar(
                  name: name.isEmpty ? 'Guest' : name,
                  url: loggedIn
                      ? ref.watch(avatarUrlProvider).valueOrNull ?? ''
                      : '',
                  size: 100,
                  colors: [t.avatarLight, t.accent],
                  badge: Container(
                    width: 24,
                    height: 24,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.photo_camera_outlined, size: 15),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      loggedIn ? (name.isEmpty ? 'Your name' : name) : 'Guest',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: servicePoppins(size: 17, weight: FontWeight.w500),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      loggedIn
                          ? (email.isEmpty ? (user?.phone ?? '') : email)
                          : 'Log in to manage your account',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: servicePoppins(size: 13),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: openEdit,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: t.editChip,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              loggedIn ? 'Edit Profile' : 'Log in',
                              style: servicePoppins(
                                size: 11.5,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Icon(
                              loggedIn ? Icons.edit : Icons.login,
                              size: 13,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          _ReferCard(theme: t, onInvite: () => shareInvite(context, ref)),
          const SizedBox(height: 22),
          _sectionTitle('For you'),
          _MenuCard(theme: t, items: forYou),
          const SizedBox(height: 22),
          _sectionTitle('Support & Info'),
          _MenuCard(
            theme: t,
            items: [
              ...support,
              if (loggedIn)
                ProfileMenuEntry(
                  Icons.logout,
                  'Log Out',
                  'Sign out of this device',
                  () => _logout(context, ref),
                ),
            ],
          ),
        ],
      ),
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: DecoratedBox(
          decoration: BoxDecoration(gradient: t.background),
          child: SafeArea(
            bottom: false,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
                  child: SizedBox(
                    width: double
                        .infinity, // full width so back sits at the left edge
                    height: 42,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Text(
                          'Profile',
                          style: servicePoppins(
                            size: 16,
                            weight: FontWeight.w500,
                          ),
                        ),
                        Positioned(
                          left: 0,
                          child: GestureDetector(
                            onTap:
                                onBack ??
                                () => context.canPop()
                                    ? context.pop()
                                    : context.go(fallbackBack),
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: const BoxDecoration(
                                color: AccountColors.backCircle,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.arrow_back, size: 20),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(child: body),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _logout(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        title: Text('Log out?', style: servicePoppins(size: 17)),
        content: Text(
          'You will need to log in again to order or book.',
          style: servicePoppins(size: 13.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(d, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(d, true),
            child: const Text('Log out'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(authRepositoryProvider).logout();
    refreshSessionProviders(ref);
    if (context.mounted) context.go(AppRouter.v2Login);
  }

  Widget _sectionTitle(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Text(text, style: servicePoppins(size: 14, weight: FontWeight.w500)),
  );
}

/// Services profile (blue).
class ServiceProfileScreen extends StatelessWidget {
  const ServiceProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileLayout(
      theme: ProfileTheme.services,
      fallbackBack: AppRouter.serviceHome,
      forYou: [
        ProfileMenuEntry(
          Icons.card_giftcard,
          'My Rewards',
          'see your earned rewards',
          () => context.push(AppRouter.serviceRewards),
        ),
        ProfileMenuEntry(
          Icons.mark_email_read_outlined,
          'My Enquiries',
          'Track the enquiries you sent',
          () => context.push(AppRouter.serviceEnquiries),
        ),
        ProfileMenuEntry(
          Icons.location_on_outlined,
          'Saved Addresses',
          'Manage your delivery locations',
          () => context.push(AppRouter.serviceAddresses),
        ),
      ],
      support: supportEntries(context, AppRouter.serviceNotifications),
    );
  }
}

/// Help / About / Privacy / Notifications rows shared by every profile.
List<ProfileMenuEntry> supportEntries(
  BuildContext context,
  String notificationsRoute,
) => [
  ProfileMenuEntry(
    Icons.help_outline,
    'Help & Support',
    'Get help and find answers',
    () => context.push(AppRouter.serviceHelp),
  ),
  ProfileMenuEntry(
    Icons.info_outline,
    'About the app',
    'Learn more about Ethalnethra',
    () => context.push(AppRouter.serviceAbout),
  ),
  ProfileMenuEntry(
    Icons.verified_user_outlined,
    'Privacy Policy',
    'How we use and protect your data',
    () => context.push(AppRouter.servicePrivacy),
  ),
  ProfileMenuEntry(
    Icons.notifications_none,
    'Notifications',
    'Order updates and messages',
    () => context.push(notificationsRoute),
  ),
];

class _ReferCard extends StatelessWidget {
  const _ReferCard({required this.theme, required this.onInvite});

  final ProfileTheme theme;
  final VoidCallback onInvite;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 8, 14, 8),
      decoration: BoxDecoration(
        color: theme.soft,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Image.asset(
            KistcherAssets.profileGiftBox,
            width: 92,
            height: 62,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const SizedBox(
              width: 92,
              height: 62,
              child: Icon(Icons.redeem, size: 40, color: Color(0xFFC62828)),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Refer & Earn',
                  style: servicePoppins(size: 14, weight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  'Invite your friends and\nearn exciting rewards',
                  style: servicePoppins(
                    size: 10,
                    color: AccountColors.grey,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: onInvite,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: theme.accent,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Invite Now',
                    style: servicePoppins(size: 12, color: Colors.white),
                  ),
                  const SizedBox(width: 6),
                  const Icon(
                    Icons.chevron_right,
                    size: 16,
                    color: Colors.white,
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

class _MenuCard extends StatelessWidget {
  const _MenuCard({required this.theme, required this.items});

  final ProfileTheme theme;
  final List<ProfileMenuEntry> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 16,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: items[i].onTap,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 16, 14),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: theme.soft,
                        borderRadius: BorderRadius.circular(6.4),
                      ),
                      child: Icon(items[i].icon, size: 20, color: theme.accent),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(items[i].title, style: servicePoppins(size: 14)),
                          const SizedBox(height: 2),
                          Text(
                            items[i].subtitle,
                            style: servicePoppins(
                              size: 11.5,
                              color: AccountColors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right,
                      color: Color(0xFF8E8E8E),
                      size: 24,
                    ),
                  ],
                ),
              ),
            ),
            if (i != items.length - 1)
              const Divider(
                height: 1,
                indent: 8,
                endIndent: 8,
                color: AccountColors.divider,
              ),
          ],
        ],
      ),
    );
  }
}

// ─────────────────────────── Edit Profile ───────────────────────────

class ServiceEditProfileScreen extends ConsumerStatefulWidget {
  const ServiceEditProfileScreen({super.key});

  @override
  ConsumerState<ServiceEditProfileScreen> createState() =>
      _ServiceEditProfileScreenState();
}

class _ServiceEditProfileScreenState
    extends ConsumerState<ServiceEditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _location = TextEditingController();
  bool _filled = false;
  bool _saving = false;
  bool _uploading = false;

  /// Pick from gallery or camera → POST /api/user/avatar.
  Future<void> _pickAvatar() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheet) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text('Choose from gallery', style: servicePoppins()),
              onTap: () => Navigator.pop(sheet, ImageSource.gallery),
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: Text('Take a photo', style: servicePoppins()),
              onTap: () => Navigator.pop(sheet, ImageSource.camera),
            ),
          ],
        ),
      ),
    );
    if (source == null) return;
    final file = await ImagePicker().pickImage(
      source: source,
      maxWidth: 1024,
      imageQuality: 85,
    );
    if (file == null || !mounted) return;
    setState(() => _uploading = true);
    try {
      await ref.read(accountRepositoryProvider).uploadAvatar(file.path);
      ref.invalidate(avatarUrlProvider);
      if (mounted) showAccountSnack(context, 'Profile photo updated');
    } catch (e) {
      if (mounted) showAccountSnack(context, e.toString());
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _location.dispose();
    super.dispose();
  }

  void _fill(UserDetails user, List<UserAddressDto> addresses) {
    if (_filled) return;
    _filled = true;
    _name.text = user.displayName;
    _email.text = user.email ?? '';
    _phone.text = user.phone ?? '';
    final a = pickDefaultAddress(addresses);
    if (a != null) _location.text = a.headerSummary();
  }

  Future<void> _save(UserDetails user) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _saving = true);
    try {
      await ref
          .read(userProfileRepositoryProvider)
          .updateUserDetails(
            name: _name.text.trim(),
            email: _email.text.trim(),
            phone: (user.phone ?? _phone.text).trim(),
            gender: user.gender,
          );
      ref.invalidate(userDetailsProvider);
      if (!mounted) return;
      showAccountSnack(context, 'Profile updated');
      context.pop();
    } catch (e) {
      if (!mounted) return;
      showAccountSnack(context, e.toString());
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final userAsync = ref.watch(userDetailsProvider);
    final addresses =
        ref.watch(userAddressesProvider).valueOrNull ??
        const <UserAddressDto>[];

    return AccountScaffold(
      title: 'Edit Profile',
      body: userAsync.when(
        loading: () => const AccountLoading(),
        error: (e, _) => AccountError(
          error: e,
          onRetry: () => ref.invalidate(userDetailsProvider),
        ),
        data: (user) {
          _fill(user, addresses);
          return Form(
            key: _formKey,
            child: ListView(
              physics: const BouncingScrollPhysics(),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.fromLTRB(
                34,
                16,
                34,
                28 + MediaQuery.paddingOf(context).bottom,
              ),
              children: [
                Center(
                  child: GestureDetector(
                    onTap: _uploading ? null : _pickAvatar,
                    child: _Avatar(
                      name: user.displayName.isEmpty ? 'You' : user.displayName,
                      url: ref.watch(avatarUrlProvider).valueOrNull ?? '',
                      size: 140,
                      badge: Container(
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(
                          color: AccountColors.blue,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: _uploading
                            ? const Padding(
                                padding: EdgeInsets.all(5),
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(
                                Icons.edit,
                                size: 13,
                                color: Colors.white,
                              ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Center(
                  child: Text(
                    user.displayName.isEmpty ? 'Your name' : user.displayName,
                    style: servicePoppins(size: 20, weight: FontWeight.w500),
                  ),
                ),
                const SizedBox(height: 4),
                Center(
                  child: Text(
                    (user.email ?? '').isEmpty
                        ? (user.phone ?? '')
                        : user.email!,
                    style: servicePoppins(size: 14, weight: FontWeight.w300),
                  ),
                ),
                const SizedBox(height: 34),
                _field(
                  'Name',
                  _name,
                  validator: (v) {
                    return (v ?? '').trim().length < 2
                        ? 'Enter your name'
                        : null;
                  },
                ),
                _field(
                  'Email address',
                  _email,
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    final t = (v ?? '').trim();
                    if (t.isEmpty) return null;
                    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(t)
                        ? null
                        : 'Enter a valid email';
                  },
                ),
                _field('Phone number', _phone, readOnly: true),
                _field(
                  'Location',
                  _location,
                  readOnly: true,
                  hint: 'Add a saved address',
                  onTap: () => context.push(AppRouter.serviceAddresses),
                ),
                const SizedBox(height: 46),
                SizedBox(
                  height: 40,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AccountColors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                      ),
                    ),
                    onPressed: _saving ? null : () => _save(user),
                    child: _saving
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            'Save Changes',
                            style: servicePoppins(
                              size: 13.5,
                              weight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _field(
    String label,
    TextEditingController c, {
    bool readOnly = false,
    String? hint,
    VoidCallback? onTap,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    OutlineInputBorder border(Color color) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: color),
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: servicePoppins(size: 11, color: AccountColors.grey),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: c,
            readOnly: readOnly,
            onTap: onTap,
            keyboardType: keyboardType,
            validator: validator,
            style: servicePoppins(size: 13, weight: FontWeight.w500),
            decoration: InputDecoration(
              isDense: true,
              hintText: hint,
              hintStyle: servicePoppins(size: 13, color: AccountColors.grey),
              suffixIcon: onTap != null
                  ? const Icon(Icons.chevron_right, size: 20)
                  : null,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 11,
              ),
              enabledBorder: border(const Color(0xFF6E6E6E)),
              border: border(const Color(0xFF6E6E6E)),
              focusedBorder: border(AccountColors.blue),
              errorBorder: border(Colors.red),
              focusedErrorBorder: border(Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────── Saved Addresses ─────────────────────────

class ServiceAddressesScreen extends ConsumerWidget {
  const ServiceAddressesScreen({super.key});

  IconData _icon(String label) {
    final l = label.toLowerCase();
    if (l.contains('home')) return Icons.home_outlined;
    if (l.contains('work') || l.contains('office')) {
      return Icons.business_center_outlined;
    }
    return Icons.location_on_outlined;
  }

  Future<void> _menu(
    BuildContext context,
    WidgetRef ref,
    UserAddressDto a,
  ) async {
    final action = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheet) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            if (!a.isDefault)
              ListTile(
                leading: const Icon(Icons.check_circle_outline),
                title: Text('Set as default', style: servicePoppins()),
                onTap: () => Navigator.pop(sheet, 'default'),
              ),
            ListTile(
              leading: const Icon(Icons.delete_outline, color: Colors.red),
              title: Text(
                'Delete address',
                style: servicePoppins(color: Colors.red),
              ),
              onTap: () => Navigator.pop(sheet, 'delete'),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
    if (action == null || !context.mounted) return;
    final repo = ref.read(userProfileRepositoryProvider);
    try {
      if (action == 'default') {
        await repo.setDefaultAddress(a.id);
        if (context.mounted)
          showAccountSnack(context, 'Default address updated');
      } else {
        final sure = await showDialog<bool>(
          context: context,
          builder: (d) => AlertDialog(
            title: Text('Delete address?', style: servicePoppins(size: 17)),
            content: Text(
              a.label.isEmpty ? a.addressLine : a.label,
              style: servicePoppins(size: 13.5),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(d, false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(d, true),
                child: const Text('Delete'),
              ),
            ],
          ),
        );
        if (sure != true) return;
        await repo.deleteAddress(a.id);
        if (context.mounted) showAccountSnack(context, 'Address deleted');
      }
      ref.invalidate(userAddressesProvider);
    } catch (e) {
      if (context.mounted) showAccountSnack(context, e.toString());
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!_loggedIn(ref)) {
      return AccountScaffold(
        title: 'Saved Addresses',
        body: AccountError(error: '401', onRetry: () {}),
      );
    }
    final addresses = ref.watch(userAddressesProvider);
    return AccountScaffold(
      title: 'Saved Addresses',
      body: addresses.when(
        loading: () => const AccountLoading(),
        error: (e, _) => AccountError(
          error: e,
          onRetry: () => ref.invalidate(userAddressesProvider),
        ),
        data: (items) => RefreshIndicator(
          color: AccountColors.blue,
          onRefresh: () async => ref.invalidate(userAddressesProvider),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              26,
              24,
              22,
              24 + MediaQuery.paddingOf(context).bottom,
            ),
            children: [
              if (items.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 60),
                  child: AccountEmpty(
                    text: 'No saved addresses yet',
                    icon: Icons.location_off_outlined,
                  ),
                ),
              for (var i = 0; i < items.length; i++) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Row(
                    children: [
                      AccountIconTile(
                        icon: _icon(items[i].label),
                        size: 48,
                        filled: true,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    items[i].label.isEmpty
                                        ? 'Address'
                                        : items[i].label,
                                    style: servicePoppins(
                                      size: 13,
                                      weight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                if (items[i].isDefault) ...[
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 1,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AccountColors.chip,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      'Default',
                                      style: servicePoppins(
                                        size: 9.5,
                                        color: AccountColors.blue,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              items[i].displayLines.replaceAll('\n', ', '),
                              style: servicePoppins(size: 11.5, height: 1.4),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => _menu(context, ref, items[i]),
                        icon: const Icon(Icons.more_vert),
                      ),
                    ],
                  ),
                ),
                if (i != items.length - 1)
                  const Divider(height: 1, color: Color(0xFFBDBDBD)),
              ],
              const SizedBox(height: 18),
              Center(
                child: TextButton.icon(
                  onPressed: () async {
                    // Map picker in this section's theme (Services blue,
                    // Kitchen gold, Mart green); it saves the address.
                    await context.push(
                      AppRouter.selectLocation,
                      extra: AccountColors.section,
                    );
                    ref.invalidate(userAddressesProvider);
                  },
                  icon: Icon(Icons.add, color: AccountColors.blue),
                  label: Text(
                    'Add new address',
                    style: servicePoppins(size: 14, color: AccountColors.blue),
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
