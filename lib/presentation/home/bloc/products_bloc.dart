import 'package:api_project/presentation/home/bloc/products_event.dart';
import 'package:api_project/presentation/home/bloc/products_state.dart';
import 'package:api_project/repository/products_repository.dart';
import 'package:bloc/bloc.dart';

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  final ProductsRepository _repository = ProductsRepository();

  ProductsBloc() : super(const ProductsState()) {
    on<FetchProducts>(_onFetchProducts);
  }

  Future<void> _onFetchProducts(
    FetchProducts event,
    Emitter<ProductsState> emit,
  ) async {
    if (event.loadMore && (state.isLoadingMore || !state.hasMore)) return;

    if (!event.loadMore) {
      emit(state.copyWith(isLoading: true, skip: 0, hasMore: true));
    } else {
      emit(state.copyWith(isLoadingMore: true));
    }

    try {
      final result = await _repository.getProducts(state.skip, state.limit);

      final newProducts = result.products ?? [];
      final updatedList = event.loadMore
          ? [...state.products, ...newProducts]
          : newProducts;

      emit(
        state.copyWith(
          products: updatedList,
          skip: state.skip + newProducts.length,
          hasMore: newProducts.length == state.limit,
          isLoading: false,
          isLoadingMore: false,
        ),
      );
    } catch (_) {
      emit(state.copyWith(isLoading: false, isLoadingMore: false));
    }
  }
}
