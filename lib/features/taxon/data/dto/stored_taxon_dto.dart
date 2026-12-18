import 'package:json_annotation/json_annotation.dart';

part 'stored_taxon_dto.g.dart';

@JsonSerializable(createToJson: true)
class StoredTaxonDto {
  const StoredTaxonDto({
    required this.key,
    required this.scientificName,
    this.canonicalName,
    required this.rank,
    this.parentKey,
    required this.numDescendants,
    this.kingdom,
    this.phylum,
    this.description,
  });

  factory StoredTaxonDto.fromJson(Map<String, dynamic> json) =>
      _$StoredTaxonDtoFromJson(json);

  Map<String, dynamic> toJson() => _$StoredTaxonDtoToJson(this);

  final int key;
  final String scientificName;
  final String? canonicalName;
  final String rank;
  final int? parentKey;
  final int numDescendants;
  final String? kingdom;
  final String? phylum;
  final String? description;
}
