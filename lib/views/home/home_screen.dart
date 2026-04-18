import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../../core/app_colors.dart';
import '../../core/app_routes.dart';
import '../../data/models/game_model.dart';
import '../../viewmodels/game_viewmodel.dart';
import '../widgets/loading_overlay.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();

  // Emoji icons for categories
  final List<Map<String, dynamic>> _categories = [
    {'id': 'exclusive', 'icon': '💎', 'label': 'Exclusive'},
    {'id': 'casino', 'icon': '♠️', 'label': 'Casino'},
    {'id': 'sports', 'icon': '⚽', 'label': 'Sports'},
    {'id': 'poker', 'icon': '🃏', 'label': 'Poker'},
    {'id': 'slots', 'icon': '🎰', 'label': 'Slots'},
    {'id': 'live', 'icon': '📺', 'label': 'Live'},
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<GameViewModel>().loadGames();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<GameViewModel>(
      builder: (context, vm, child) {
        return LoadingOverlay(
          isLoading: vm.isLoading && vm.games.isEmpty,
          message: 'Loading games...',
          child: Scaffold(
            backgroundColor: AppColors.backgroundDark,
            body: SafeArea(
              child: Column(
                children: [
                  _buildTopBar(),
                  Expanded(
                    child: RefreshIndicator(
                      color: AppColors.amber,
                      backgroundColor: AppColors.backgroundCard,
                      onRefresh: () => context.read<GameViewModel>().loadGames(),
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildBonusSection(),
                            const SizedBox(height: 12),
                            _buildSearchBar(),
                            const SizedBox(height: 12),
                            _buildCategoryTabs(vm),
                            const SizedBox(height: 8),
                            _buildGameGrid(vm),
                            _buildFooter(),
                          ],
                        ),
                      ),
                    ),
                  ),
                  _buildBottomNav(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ─────────────────────────────────────────────
  //  TOP BAR
  // ─────────────────────────────────────────────
  Widget _buildTopBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: AppColors.primaryPurpleDark,
      child: Row(
        children: [
          // Logo
          RichText(
            text: TextSpan(children: [
              TextSpan(
                text: 'PLAY',
                style: GoogleFonts.outfit(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  fontStyle: FontStyle.italic,
                ),
              ),
              TextSpan(
                text: 'CRYPTO',
                style: GoogleFonts.outfit(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: AppColors.amber,
                  fontStyle: FontStyle.italic,
                ),
              ),
              TextSpan(
                text: '365',
                style: GoogleFonts.outfit(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.amberLight,
                ),
              ),
            ]),
          ),
          const Spacer(),
          // Refer & Earn
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: AppColors.amber,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: AppColors.amber.withOpacity(0.4),
                  blurRadius: 8,
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Row(
              children: [
                Text(
                  'REFER & EARN',
                  style: GoogleFonts.outfit(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primaryPurpleDark,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.arrow_forward_ios,
                    size: 10, color: AppColors.primaryPurpleDark),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  //  BONUS SECTION
  // ─────────────────────────────────────────────
  Widget _buildBonusSection() {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      decoration: BoxDecoration(
        color: const Color(0xFF2D0050),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primaryPurpleLight.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            // Header row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Bonus',
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                Row(
                  children: [
                    _bonusTabChip('Daily', true),
                    const SizedBox(width: 8),
                    _bonusTabChip('Weekly', false),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Cards row
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _bonusCard(
                    'DEPOSIT\nBonus',
                    '৳ 0',
                    const Color(0xFF1A6B2A),
                    const Color(0xFF2ECC71),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _bonusCard(
                    'REBATE\nBonus',
                    '৳ 0',
                    const Color(0xFF7A5500),
                    const Color(0xFFFFBB00),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _bonusCard(
                    'LOSSBACK\nBonus',
                    'Coming\nSoon',
                    const Color(0xFF7A0000),
                    const Color(0xFFFF4444),
                    isComingSoon: true,
                  ),
                ),
                const SizedBox(width: 8),
                // Total bonus + Claim All
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'TOTAL BONUS',
                        style: GoogleFonts.outfit(
                          fontSize: 10,
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        '৳ 0.0000',
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFFD140), Color(0xFFFF8C00)],
                          ),
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.amber.withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            'Claim All',
                            style: GoogleFonts.outfit(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: AppColors.primaryPurpleDark,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _bonusTabChip(String label, bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: isActive ? AppColors.amber : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: GoogleFonts.outfit(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color:
              isActive ? AppColors.primaryPurpleDark : AppColors.textSecondary,
        ),
      ),
    );
  }

  Widget _bonusCard(
    String title,
    String value,
    Color bgColor,
    Color accentColor, {
    bool isComingSoon = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: accentColor.withOpacity(0.4), width: 1),
      ),
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              fontSize: 9,
              fontWeight: FontWeight.w700,
              color: accentColor,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              value,
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                fontSize: isComingSoon ? 9 : 12,
                fontWeight: FontWeight.w800,
                color: accentColor,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  //  SEARCH BAR
  // ─────────────────────────────────────────────
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFF2D0050),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: AppColors.primaryPurpleLight.withOpacity(0.4),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 14),
                  const Icon(Icons.search, color: AppColors.textHint, size: 22),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onChanged: (q) =>
                          context.read<GameViewModel>().setSearchQuery(q),
                      style:
                          GoogleFonts.outfit(fontSize: 14, color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Search games...',
                        hintStyle: GoogleFonts.outfit(
                          fontSize: 13,
                          color: AppColors.textHint,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: const Color(0xFF2D0050),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: AppColors.primaryPurpleLight.withOpacity(0.4),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.chat_bubble_outline,
                    color: AppColors.amber, size: 18),
                const SizedBox(width: 6),
                Text(
                  'Live chat',
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  //  CATEGORY TABS  (gaming icon style)
  // ─────────────────────────────────────────────
  Widget _buildCategoryTabs(GameViewModel vm) {
    return SizedBox(
      height: 68,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: _categories.length,
        itemBuilder: (context, i) {
          final cat = _categories[i];
          final isSelected = vm.selectedCategory == cat['id'];
          return GestureDetector(
            onTap: () => vm.setCategory(cat['id'] as String),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 10),
              width: 60,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.amber : const Color(0xFF2D0050),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected
                      ? AppColors.amber
                      : AppColors.primaryPurpleLight.withOpacity(0.4),
                  width: 1.5,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: AppColors.amber.withOpacity(0.35),
                          blurRadius: 10,
                          spreadRadius: 1,
                        )
                      ]
                    : null,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    cat['icon'] as String,
                    style: const TextStyle(fontSize: 22),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ─────────────────────────────────────────────
  //  GAME GRID  (gaming card style)
  // ─────────────────────────────────────────────
  Widget _buildGameGrid(GameViewModel vm) {
    if (vm.isLoading) return _buildShimmerGrid();

    if (vm.games.isEmpty) {
      return _buildComingSoon();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.78,
        ),
        itemCount: vm.games.length,
        itemBuilder: (ctx, i) => _buildGameCard(vm.games[i]),
      ),
    );
  }

  Widget _buildGameCard(GameModel game) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF2D0050),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.primaryPurpleLight.withOpacity(0.35),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Image / placeholder
          Expanded(
            flex: 3,
            child: ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(14)),
              child: game.imageUrl.isNotEmpty
                  ? Image.network(
                      game.imageUrl,
                      fit: BoxFit.cover,
                      loadingBuilder: (_, child, prog) {
                        if (prog == null) return child;
                        return _gamePlaceholderIcon(game.name);
                      },
                      errorBuilder: (_, __, ___) =>
                          _gamePlaceholderIcon(game.name),
                    )
                  : _gamePlaceholderIcon(game.name),
            ),
          ),
          // Game name at bottom
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.fromLTRB(6, 4, 6, 6),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Short label (first word, amber)
                  Text(
                    game.name.split(' ').first,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.outfit(
                      fontSize: 10,
                      color: AppColors.amber,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  // Full game name (white, bold)
                  Text(
                    game.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.outfit(
                      fontSize: 11,
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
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

  Widget _gamePlaceholderIcon(String name) {
    return Container(
      color: const Color(0xFF3D006A),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Gaming dice icon in amber
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: AppColors.amber.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.amber.withOpacity(0.5),
                  width: 1.5,
                ),
              ),
              child: const Stack(
                alignment: Alignment.center,
                children: [
                   Icon(
                    Icons.casino_outlined,
                    color: AppColors.amber,
                    size: 28,
                  ),
                  // Dice dots decorations
                ],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              name.length > 8 ? name.substring(0, 8) : name,
              style: GoogleFonts.outfit(
                fontSize: 9,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildComingSoon() {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.symmetric(vertical: 48),
      decoration: BoxDecoration(
        color: const Color(0xFF2D0050),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          const Text('🎮', style: TextStyle(fontSize: 52)),
          const SizedBox(height: 12),
          Text(
            'Coming Soon',
            style: GoogleFonts.outfit(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.error,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Exciting games are on the way!',
            style: GoogleFonts.outfit(
              fontSize: 13,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShimmerGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.78,
        ),
        itemCount: 9,
        itemBuilder: (_, __) {
          return Shimmer.fromColors(
            baseColor: const Color(0xFF2D0050),
            highlightColor: const Color(0xFF4A0080),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF2D0050),
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          );
        },
      ),
    );
  }

  // ─────────────────────────────────────────────
  //  FOOTER
  // ─────────────────────────────────────────────
  Widget _buildFooter() {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 16, 12, 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF200038),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 16,
            runSpacing: 10,
            children: [
              'About Us',
              'Privacy Policy',
              'Terms and Conditions',
              'Responsible gaming',
            ]
                .map(
                  (t) => Text(
                    t,
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 12),
          Text(
            '© 2026 PlayCrypto365. All Rights Reserved.',
            style: GoogleFonts.outfit(
              fontSize: 11,
              color: AppColors.textHint,
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  //  BOTTOM NAV
  // ─────────────────────────────────────────────
  Widget _buildBottomNav() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.primaryPurpleDark,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 14,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // English
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.language,
                  color: AppColors.textSecondary, size: 22),
              const SizedBox(height: 2),
              Text(
                'English',
                style: GoogleFonts.outfit(
                  fontSize: 10,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          // App (Center logo button)
          _navLogoButton(),
          // Login
          GestureDetector(
            onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.login),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.login_rounded,
                    color: AppColors.textSecondary, size: 22),
                const SizedBox(height: 2),
                Text(
                  'Login',
                  style: GoogleFonts.outfit(
                    fontSize: 10,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _navLogoButton() {
    return Container(
      transform: Matrix4.translationValues(0, -15, 0),
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        color: AppColors.primaryPurpleLight,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.amber, width: 2),
        boxShadow: [
          BoxShadow(
            color: AppColors.amber.withOpacity(0.3),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.grid_view_rounded, color: AppColors.amber, size: 24),
            Text(
              'APP',
              style: GoogleFonts.outfit(
                fontSize: 9,
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
