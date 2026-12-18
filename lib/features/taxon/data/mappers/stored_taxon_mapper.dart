import 'package:my_catalog/features/taxon/data/dto/stored_taxon_dto.dart';
import 'package:my_catalog/features/taxon/domain/taxon_model.dart';
import 'package:my_catalog/features/taxon/domain/taxon_rank.dart';

extension TaxonModelStoredMapper on TaxonModel {
  StoredTaxonDto toStored() => StoredTaxonDto(
    key: key,
    scientificName: scientificName,
    canonicalName: canonicalName,
    rank: rank.name,
    parentKey: parentKey,
    numDescendants: numDescendants,
    kingdom: kingdom,
    phylum: phylum,
    description: description,
  );
}

extension StoredTaxonDtoMapper on StoredTaxonDto {
  TaxonModel toModel() => TaxonModel(
    key: key,
    scientificName: scientificName,
    canonicalName: canonicalName,
    rank: _ranksByName[rank] ?? TaxonRank.unknown,
    parentKey: parentKey,
    numDescendants: numDescendants,
    kingdom: kingdom,
    phylum: phylum,
    description: description,
  );
}

final Map<String, TaxonRank> _ranksByName = TaxonRank.values.asNameMap();
