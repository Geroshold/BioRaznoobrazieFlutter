import 'package:my_catalog/common/platform/export_result.dart';
import 'package:my_catalog/features/taxon/domain/taxon_model.dart';

abstract interface class IFavoritesRepository {
  Future<List<TaxonModel>> getAll();

  Future<void> saveAll(List<TaxonModel> items);

  Future<ExportResult> export(List<TaxonModel> items);
}
