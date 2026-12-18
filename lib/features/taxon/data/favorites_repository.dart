import 'package:my_catalog/common/platform/file_export.dart';
import 'package:my_catalog/features/taxon/data/data_sources/i_local_taxon_data_source.dart';
import 'package:my_catalog/features/taxon/data/mappers/stored_taxon_mapper.dart';
import 'package:my_catalog/features/taxon/domain/i_favorites_repository.dart';
import 'package:my_catalog/features/taxon/domain/taxon_model.dart';

final class FavoritesRepository implements IFavoritesRepository {
  const FavoritesRepository(this._local);

  final ILocalTaxonDataSource _local;

  @override
  Future<List<TaxonModel>> getAll() async => [
    for (final item in await _local.getFavorites()) item.toModel(),
  ];

  @override
  Future<void> saveAll(List<TaxonModel> items) =>
      _local.saveFavorites([for (final item in items) item.toStored()]);

  @override
  Future<ExportResult> export(List<TaxonModel> items) {
    final lines = [
      'key,scientificName,canonicalName,rank,numDescendants',
      for (final item in items)
        '${item.key},${_csvCell(item.scientificName)},${_csvCell(item.canonicalName ?? '')},${item.rank.name},${item.numDescendants}',
    ];
    return exportTextFile(_fileName, '${lines.join('\n')}\n');
  }

  static String _csvCell(String value) {
    if (!value.contains(',') && !value.contains('"') && !value.contains('\n')) {
      return value;
    }
    return '"${value.replaceAll('"', '""')}"';
  }

  static const String _fileName = 'taxon_favorites.csv';
}
