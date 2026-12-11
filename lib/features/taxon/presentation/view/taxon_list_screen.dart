import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:my_catalog/common/navigation/app_router.dart';
import 'package:my_catalog/common/network/load_exception.dart';
import 'package:my_catalog/common/platform/export_result.dart';
import 'package:my_catalog/common/widgets/app_scaffold.dart';
import 'package:my_catalog/common/widgets/load_error_view.dart';
import 'package:my_catalog/features/taxon/domain/taxon_model.dart';
import 'package:my_catalog/features/taxon/presentation/cubit/favorites/favorites_cubit.dart';
import 'package:my_catalog/features/taxon/presentation/cubit/list/taxon_list_cubit.dart';
import 'package:my_catalog/features/taxon/presentation/cubit/list/taxon_list_state.dart';
import 'package:my_catalog/features/taxon/presentation/view/widgets/cache_banner.dart';
import 'package:my_catalog/features/taxon/presentation/view/widgets/search_field.dart';
import 'package:my_catalog/features/taxon/presentation/view/widgets/taxon_card.dart';
import 'package:my_catalog/l10n/app_localizations.dart';

class TaxonListScreen extends StatefulWidget {
  const TaxonListScreen({super.key});

  @override
  State<TaxonListScreen> createState() => _TaxonListScreenState();
}

class _TaxonListScreenState extends State<TaxonListScreen> {
  late final TextEditingController _searchController;
  bool _showFavorites = false;
  String _mainQuery = '';
  String _favoritesQuery = '';

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleFavorites() {
    setState(() {
      if (_showFavorites) {
        _showFavorites = false;
        _favoritesQuery = '';
        _searchController.text = _mainQuery;
      } else {
        _mainQuery = _searchController.text;
        _showFavorites = true;
        _favoritesQuery = '';
        _searchController.clear();
      }
    });
  }

  void _onSearchChanged(String query) {
    if (_showFavorites) {
      setState(() => _favoritesQuery = query);
    } else {
      _mainQuery = query;
      context.read<TaxonListCubit>().search(query);
    }
  }

  Future<void> _export(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final result = await context.read<FavoritesCubit>().export();
    final message = switch (result) {
      SavedTo(:final path) => l10n.exportSavedTo(path),
      Downloaded() => l10n.exportDownloaded,
      NotSupported() => l10n.exportNotSupported,
      ExportFailed(:final reason) => l10n.exportFailed(reason),
    };
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<TaxonListCubit>();

    return AppScaffold(
      showGlobalActions: true,
      actions: [
        if (_showFavorites)
          BlocBuilder<FavoritesCubit, List<TaxonModel>>(
            builder: (context, favorites) => IconButton(
              onPressed: favorites.isEmpty ? null : () => _export(context),
              tooltip: l10n.actionExportFavorites,
              icon: const Icon(Icons.file_download),
            ),
          ),
      ],
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Row(
              children: [
                Expanded(
                  child: SearchField(
                    controller: _searchController,
                    onChanged: _onSearchChanged,
                  ),
                ),
                const SizedBox(width: 8),
                _FavoritesToggleButton(
                  selected: _showFavorites,
                  onPressed: _toggleFavorites,
                ),
              ],
            ),
          ),
          BlocBuilder<TaxonListCubit, TaxonListState>(
            builder: (context, state) {
              final showBanner = switch (state) {
                TaxonListLoaded(:final fromCache) => fromCache,
                TaxonListFailure(:final error) =>
                  _showFavorites &&
                  (error is NoConnectionException ||
                      error is TimeoutLoadException),
                TaxonListLoading() => false,
              };
              return showBanner ? const CacheBanner() : const SizedBox.shrink();
            },
          ),
          Expanded(
            child: _showFavorites
                ? _FavoritesList(query: _favoritesQuery)
                : BlocBuilder<TaxonListCubit, TaxonListState>(
                    builder: (context, state) => switch (state) {
                      TaxonListLoading() => const Center(
                        child: CircularProgressIndicator(),
                      ),
                      TaxonListFailure(:final error) => Center(
                        child: LoadErrorView(
                          error: error,
                          onRetry: cubit.retry,
                        ),
                      ),
                      TaxonListLoaded(:final items) when items.isEmpty => Center(
                        child: Text(l10n.searchEmpty),
                      ),
                      TaxonListLoaded() => _TaxonList(state: state),
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _FavoritesToggleButton extends StatelessWidget {
  const _FavoritesToggleButton({
    required this.selected,
    required this.onPressed,
  });

  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final label = AppLocalizations.of(context).actionOpenFavorites;
    final style = ButtonStyle(
      minimumSize: WidgetStateProperty.all(const Size(0, 48)),
      padding: WidgetStateProperty.all(
        const EdgeInsets.symmetric(horizontal: 12),
      ),
    );

    if (selected) {
      return FilledButton.icon(
        style: style,
        onPressed: onPressed,
        icon: const Icon(Icons.star),
        label: Text(label),
      );
    }

    return OutlinedButton.icon(
      style: style,
      onPressed: onPressed,
      icon: const Icon(Icons.star_border),
      label: Text(label),
    );
  }
}

class _FavoritesList extends StatelessWidget {
  const _FavoritesList({required this.query});

  final String query;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocBuilder<FavoritesCubit, List<TaxonModel>>(
      builder: (context, items) {
        if (items.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(l10n.favoritesEmpty, textAlign: TextAlign.center),
            ),
          );
        }
        final filtered = _filterFavorites(items, query);
        if (filtered.isEmpty) {
          return Center(child: Text(l10n.searchEmpty));
        }
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: filtered.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) => TaxonCard(
            taxon: filtered[index],
            onTap: () => context.go(AppRoutes.detail(filtered[index].key)),
          ),
        );
      },
    );
  }

  static List<TaxonModel> _filterFavorites(
    List<TaxonModel> items,
    String query,
  ) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return items;
    return [
      for (final item in items)
        if (item.scientificName.toLowerCase().contains(normalized) ||
            (item.canonicalName?.toLowerCase().contains(normalized) ?? false))
          item,
    ];
  }
}

class _TaxonList extends StatefulWidget {
  const _TaxonList({required this.state});

  final TaxonListLoaded state;

  @override
  State<_TaxonList> createState() => _TaxonListState();
}

class _TaxonListState extends State<_TaxonList> {
  late final ScrollController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ScrollController()..addListener(_onScroll);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_controller.position.extentAfter < 240) {
      context.read<TaxonListCubit>().fetchNextPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final showFooter = state.isLoadingMore || state.loadMoreError != null;

    return ListView.separated(
      key: const PageStorageKey('taxon_list'),
      controller: _controller,
      padding: const EdgeInsets.all(16),
      itemCount: state.items.length + (showFooter ? 1 : 0),
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        if (index >= state.items.length) {
          if (state.loadMoreError != null) {
            return LoadErrorView(
              error: state.loadMoreError!,
              onRetry: () => context.read<TaxonListCubit>().fetchNextPage(),
            );
          }
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        return TaxonCard(
          taxon: state.items[index],
          onTap: () => context.go(AppRoutes.detail(state.items[index].key)),
        );
      },
    );
  }
}
