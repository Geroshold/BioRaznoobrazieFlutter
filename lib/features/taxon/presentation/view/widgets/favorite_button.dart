import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_catalog/features/taxon/domain/taxon_model.dart';
import 'package:my_catalog/features/taxon/presentation/cubit/favorites/favorites_cubit.dart';
import 'package:my_catalog/l10n/app_localizations.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({
    super.key,
    required this.taxon,
    this.compact = false,
  });

  final TaxonModel taxon;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final selected = context.watch<FavoritesCubit>().contains(taxon.key);
    return IconButton(
      onPressed: () => context.read<FavoritesCubit>().toggle(taxon),
      tooltip: selected ? l10n.actionRemoveFavorite : l10n.actionAddFavorite,
      visualDensity: compact ? VisualDensity.compact : null,
      padding: compact ? EdgeInsets.zero : null,
      constraints: compact
          ? const BoxConstraints(minWidth: 32, minHeight: 32)
          : null,
      icon: Icon(
        selected ? Icons.star : Icons.star_border,
        size: compact ? 20 : null,
        color: selected ? theme.colorScheme.primary : null,
      ),
    );
  }
}
