import 'package:flutter/material.dart';
import 'package:my_catalog/common/layout/breakpoints.dart';
import 'package:my_catalog/features/taxon/presentation/view/taxon_list_screen.dart';
import 'package:my_catalog/l10n/app_localizations.dart';

class TaxonHomeScreen extends StatelessWidget {
  const TaxonHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Breakpoints.isExpanded(context)) return const TaxonListScreen();
    final theme = Theme.of(context);
    return Scaffold(
      body: Center(
        child: Text(
          AppLocalizations.of(context).selectRecordHint,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
