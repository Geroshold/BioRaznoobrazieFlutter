import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_catalog/common/platform/export_result.dart';
import 'package:my_catalog/features/taxon/domain/i_favorites_repository.dart';
import 'package:my_catalog/features/taxon/domain/taxon_model.dart';

class FavoritesCubit extends Cubit<List<TaxonModel>> {
  FavoritesCubit(this._repository) : super(const []);

  final IFavoritesRepository _repository;

  Future<void> load() async {
    final items = await _repository.getAll();
    if (!isClosed) emit(items);
  }

  bool contains(int key) => state.any((item) => item.key == key);

  Future<void> toggle(TaxonModel taxon) async {
    final next = contains(taxon.key)
        ? [
            for (final item in state)
              if (item.key != taxon.key) item,
          ]
        : [...state, taxon];
    emit(next);
    await _repository.saveAll(next);
  }

  Future<ExportResult> export() => _repository.export(state);
}
