import 'package:my_catalog/common/network/load_exception.dart';
import 'package:my_catalog/features/taxon/data/data_sources/i_local_taxon_data_source.dart';
import 'package:my_catalog/features/taxon/data/data_sources/i_taxon_data_source.dart';
import 'package:my_catalog/features/taxon/data/mappers/stored_taxon_mapper.dart';
import 'package:my_catalog/features/taxon/data/mappers/taxon_mapper.dart';
import 'package:my_catalog/features/taxon/data/utils/html_util.dart';
import 'package:my_catalog/features/taxon/domain/i_taxon_repository.dart';
import 'package:my_catalog/features/taxon/domain/taxon_model.dart';
import 'package:my_catalog/features/taxon/domain/taxon_page_model.dart';

final class TaxonRepository implements ITaxonRepository {
  const TaxonRepository(this._network, this._local);

  final ITaxonDataSource _network;
  final ILocalTaxonDataSource _local;

  @override
  Future<TaxonPageModel> getTaxons({
    required int offset,
    required int limit,
  }) async {
    try {
      final page = await _network.searchTaxonPage(offset: offset, limit: limit);
      final items = page.results.map((dto) => dto.toModel()).toList();
      await _local.savePage(
        offset: offset,
        limit: limit,
        items: [for (final item in items) item.toStored()],
      );
      return TaxonPageModel(items: items, fromCache: false);
    } on LoadException catch (error) {
      if (error is! NoConnectionException && error is! TimeoutLoadException) {
        rethrow;
      }
      final cached = await _local.getPage(offset: offset, limit: limit);
      if (cached == null) rethrow;
      return TaxonPageModel(
        items: [for (final item in cached) item.toModel()],
        fromCache: true,
      );
    }
  }

  @override
  Future<TaxonModel> getTaxon(int key) async {
    try {
      final dto = await _network.getTaxon(key);
      final model = dto.toModel();

      var description = model.description;
      try {
        final descriptions = await _network.getTaxonDescriptions(key);
        if (descriptions.isNotEmpty &&
            descriptions.first.description.isNotEmpty) {
          description = stripHtml(descriptions.first.description);
        }
      } on LoadException {
        description = model.description;
      }

      final result = model.copyWith(description: description);
      await _local.saveTaxon(result.toStored());
      return result;
    } on LoadException catch (error) {
      if (error is! NoConnectionException && error is! TimeoutLoadException) {
        rethrow;
      }
      final cached = await _local.getTaxon(key);
      if (cached == null) rethrow;
      return cached.toModel();
    }
  }

  @override
  Future<List<TaxonModel>> getChildren(int parentKey) async {
    final page = await _network.getTaxonChildrenPage(
      parentKey: parentKey,
      offset: 0,
      limit: 100,
    );
    return page.results.map((dto) => dto.toModel()).toList();
  }

  @override
  Future<List<TaxonModel>> search(String query, {int? parentKey}) async {
    final page = await _network.searchTaxonPage(
      query: query,
      highertaxonKey: parentKey,
      offset: 0,
      limit: 50,
    );
    return page.results.map((dto) => dto.toModel()).toList();
  }
}
