import 'dart:convert';

import 'package:my_catalog/features/taxon/data/data_sources/i_local_taxon_data_source.dart';
import 'package:my_catalog/features/taxon/data/dto/stored_taxon_dto.dart';
import 'package:shared_preferences/shared_preferences.dart';

final class LocalTaxonDataSource implements ILocalTaxonDataSource {
  LocalTaxonDataSource(this._prefs);

  final SharedPreferencesAsync _prefs;

  static const String _favoritesKey = 'favorites';

  static String _pageKey(int offset, int limit) => 'page_${offset}_$limit';

  static String _taxonKey(int key) => 'taxon_$key';

  @override
  Future<List<StoredTaxonDto>?> getPage({
    required int offset,
    required int limit,
  }) => _readList(_pageKey(offset, limit));

  @override
  Future<void> savePage({
    required int offset,
    required int limit,
    required List<StoredTaxonDto> items,
  }) => _writeList(_pageKey(offset, limit), items);

  @override
  Future<StoredTaxonDto?> getTaxon(int key) => _readItem(_taxonKey(key));

  @override
  Future<void> saveTaxon(StoredTaxonDto item) =>
      _writeItem(_taxonKey(item.key), item);

  @override
  Future<List<StoredTaxonDto>> getFavorites() async =>
      await _readList(_favoritesKey) ?? [];

  @override
  Future<void> saveFavorites(List<StoredTaxonDto> items) =>
      _writeList(_favoritesKey, items);

  Future<List<StoredTaxonDto>?> _readList(String key) async {
    try {
      final json = await _prefs.getString(key);
      if (json == null) return null;
      final list = jsonDecode(json) as List<dynamic>;
      return [
        for (final item in list)
          StoredTaxonDto.fromJson(item as Map<String, dynamic>),
      ];
    } on Object {
      return null;
    }
  }

  Future<void> _writeList(String key, List<StoredTaxonDto> items) => _prefs
      .setString(key, jsonEncode([for (final item in items) item.toJson()]));

  Future<StoredTaxonDto?> _readItem(String key) async {
    try {
      final json = await _prefs.getString(key);
      if (json == null) return null;
      final map = jsonDecode(json) as Map<String, dynamic>;
      return StoredTaxonDto.fromJson(map);
    } on Object {
      return null;
    }
  }

  Future<void> _writeItem(String key, StoredTaxonDto item) =>
      _prefs.setString(key, jsonEncode(item.toJson()));
}
