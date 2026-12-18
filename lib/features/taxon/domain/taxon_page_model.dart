import 'package:my_catalog/features/taxon/domain/taxon_model.dart';

final class TaxonPageModel {
  const TaxonPageModel({required this.items, required this.fromCache});

  final List<TaxonModel> items;
  final bool fromCache;
}
