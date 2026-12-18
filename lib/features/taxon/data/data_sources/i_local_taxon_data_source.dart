import 'package:my_catalog/features/taxon/data/dto/stored_taxon_dto.dart';

abstract interface class ILocalTaxonDataSource {
  Future<List<StoredTaxonDto>?> getPage({
    required int offset,
    required int limit,
  });

  Future<void> savePage({
    required int offset,
    required int limit,
    required List<StoredTaxonDto> items,
  });

  Future<StoredTaxonDto?> getTaxon(int key);

  Future<void> saveTaxon(StoredTaxonDto item);

  Future<List<StoredTaxonDto>> getFavorites();

  Future<void> saveFavorites(List<StoredTaxonDto> items);
}
