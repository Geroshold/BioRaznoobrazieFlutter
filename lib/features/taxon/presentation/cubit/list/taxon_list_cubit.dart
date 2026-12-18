import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_catalog/common/network/load_exception.dart';
import 'package:my_catalog/features/taxon/domain/i_taxon_repository.dart';
import 'package:my_catalog/features/taxon/domain/taxon_page_model.dart';
import 'package:my_catalog/features/taxon/presentation/cubit/list/taxon_list_state.dart';

class TaxonListCubit extends Cubit<TaxonListState> {
  TaxonListCubit(this._repository, {this.parentKey})
    : super(const TaxonListLoading(query: ''));

  final ITaxonRepository _repository;
  final int? parentKey;

  final int _limit = 20;

  Future<void> load() async {
    final loading = TaxonListLoading(query: '');
    emit(loading);

    try {
      final TaxonPageModel page;
      if (parentKey == null) {
        page = await _repository.getTaxons(offset: 0, limit: _limit);
      } else {
        final children = await _repository.getChildren(parentKey!);
        page = TaxonPageModel(items: children, fromCache: false);
      }
      if (isClosed || !identical(state, loading)) return;

      final reachedMax = parentKey != null || page.items.length < _limit;

      emit(
        TaxonListLoaded(
          query: '',
          items: page.items,
          hasReachedMax: reachedMax,
          fromCache: page.fromCache,
        ),
      );
    } on LoadException catch (error) {
      if (isClosed || !identical(state, loading)) return;
      emit(TaxonListFailure(query: '', error: error));
    }
  }

  Future<void> retry() async {
    if (state.query.isNotEmpty) {
      await search(state.query);
    } else {
      await load();
    }
  }

  Future<void> search(String query) async {
    if (query.isEmpty) {
      await load();
      return;
    }

    final loading = TaxonListLoading(query: query);
    emit(loading);

    try {
      final items = await _repository.search(query, parentKey: parentKey);
      if (isClosed || !identical(state, loading)) return;

      emit(TaxonListLoaded(query: query, items: items, hasReachedMax: true));
    } on LoadException catch (error) {
      if (isClosed || !identical(state, loading)) return;
      emit(TaxonListFailure(query: query, error: error));
    }
  }

  Future<void> fetchNextPage() async {
    final currentState = state;
    if (currentState is! TaxonListLoaded ||
        currentState.isLoadingMore ||
        currentState.hasReachedMax ||
        currentState.query.isNotEmpty ||
        parentKey != null) {
      return;
    }

    final loading = currentState.copyWith(
      isLoadingMore: true,
      clearLoadMoreError: true,
    );
    emit(loading);

    try {
      final nextPage = await _repository.getTaxons(
        offset: currentState.items.length,
        limit: _limit,
      );

      if (isClosed || !identical(state, loading)) return;

      if (nextPage.items.isEmpty) {
        emit(
          loading.copyWith(
            isLoadingMore: false,
            hasReachedMax: true,
            fromCache: currentState.fromCache || nextPage.fromCache,
          ),
        );
      } else {
        emit(
          loading.copyWith(
            items: [...currentState.items, ...nextPage.items],
            isLoadingMore: false,
            hasReachedMax: nextPage.items.length < _limit,
            fromCache: currentState.fromCache || nextPage.fromCache,
          ),
        );
      }
    } on LoadException catch (error) {
      if (isClosed || !identical(state, loading)) return;
      emit(loading.copyWith(isLoadingMore: false, loadMoreError: error));
    }
  }
}
