// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stored_taxon_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoredTaxonDto _$StoredTaxonDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('StoredTaxonDto', json, ($checkedConvert) {
      final val = StoredTaxonDto(
        key: $checkedConvert('key', (v) => (v as num).toInt()),
        scientificName: $checkedConvert('scientificName', (v) => v as String),
        canonicalName: $checkedConvert('canonicalName', (v) => v as String?),
        rank: $checkedConvert('rank', (v) => v as String),
        parentKey: $checkedConvert('parentKey', (v) => (v as num?)?.toInt()),
        numDescendants: $checkedConvert(
          'numDescendants',
          (v) => (v as num).toInt(),
        ),
        kingdom: $checkedConvert('kingdom', (v) => v as String?),
        phylum: $checkedConvert('phylum', (v) => v as String?),
        description: $checkedConvert('description', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$StoredTaxonDtoToJson(StoredTaxonDto instance) =>
    <String, dynamic>{
      'key': instance.key,
      'scientificName': instance.scientificName,
      'canonicalName': instance.canonicalName,
      'rank': instance.rank,
      'parentKey': instance.parentKey,
      'numDescendants': instance.numDescendants,
      'kingdom': instance.kingdom,
      'phylum': instance.phylum,
      'description': instance.description,
    };
