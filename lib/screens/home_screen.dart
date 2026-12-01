import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/game_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/app_bottom_bar.dart';
import '../widgets/empty_state.dart';
import '../widgets/featured_banner.dart';
import '../widgets/game_card.dart';
import '../widgets/genre_filter_bar.dart';
import '../widgets/search_field.dart';
import '../widgets/section_header.dart';
import '../widgets/top_bar.dart';
import '../widgets/trending_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GameProvider>();
    final games = provider.visibleGames;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TopBar(),
              const SizedBox(height: 18),

              // SEARCH BAR
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: SearchField(),
              ),
              const SizedBox(height: 16),

              // CHIP GENRE
              const GenreFilterBar(),
              const SizedBox(height: 22),

              // FEATURED BANNER
              const FeaturedBanner(),
              const SizedBox(height: 26),

              // TRENDING
              const SectionHeader(title: 'Trending'),
              const SizedBox(height: 12),
              const TrendingList(),
              const SizedBox(height: 26),

              // GRID SEMUA GAME
              SectionHeader(
                title: provider.wishlistOnly ? 'Wishlist Saya' : 'All Games',
                actionLabel: '${games.length} game',
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: games.isEmpty
                    ? const EmptyState()
                    : GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.zero,
                        itemCount: games.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 18,
                          crossAxisSpacing: 14,
                          childAspectRatio: 0.58,
                        ),
                        itemBuilder: (context, index) {
                          final game = games[index];
                          return GameCard(
                            game: game,
                            isFavorite: provider.isFavorite(game.id),
                            onFavoriteTap: () {
                              final added = context
                                  .read<GameProvider>()
                                  .toggleFavorite(game.id);
                              ScaffoldMessenger.of(context)
                                ..hideCurrentSnackBar()
                                ..showSnackBar(
                                  SnackBar(
                                    duration: const Duration(seconds: 1),
                                    content: Text(
                                      added
                                          ? '${game.title} ditambahkan ke wishlist'
                                          : '${game.title} dihapus dari wishlist',
                                    ),
                                  ),
                                );
                            },
                          );
                        },
                      ),
              ),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const AppBottomBar(),
    );
  }
}