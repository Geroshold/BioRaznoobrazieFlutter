import 'package:flutter/material.dart';
import 'package:my_catalog/common/layout/breakpoints.dart';
import 'package:my_catalog/features/taxon/presentation/view/taxon_list_screen.dart';

class AdaptiveShell extends StatelessWidget {
  const AdaptiveShell({super.key, required this.child});

  final Widget child;

  static const double _listWidth = 420;

  @override
  Widget build(BuildContext context) {
    if (!Breakpoints.isExpanded(context)) return child;
    return Row(
      children: [
        const SizedBox(width: _listWidth, child: TaxonListScreen()),
        const VerticalDivider(width: 1),
        Expanded(child: child),
      ],
    );
  }
}
