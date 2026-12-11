import 'package:flutter/material.dart';
import 'package:my_catalog/common/layout/breakpoints.dart';
import 'package:my_catalog/common/widgets/locale_toggle_button.dart';
import 'package:my_catalog/common/widgets/theme_toggle_button.dart';
import 'package:my_catalog/l10n/app_localizations.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.body,
    this.actions = const [],
    this.showGlobalActions,
  });

  final Widget body;
  final List<Widget> actions;
  final bool? showGlobalActions;

  @override
  Widget build(BuildContext context) {
    final showGlobal = showGlobalActions ?? !Breakpoints.isExpanded(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context).appTitle),
        actions: [
          ...actions,
          if (showGlobal) ...const [
            LocaleToggleButton(),
            ThemeToggleButton(),
          ],
        ],
      ),
      body: body,
    );
  }
}
