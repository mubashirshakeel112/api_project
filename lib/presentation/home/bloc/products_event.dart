import 'package:equatable/equatable.dart';

abstract class ProductsEvent extends Equatable {
  const ProductsEvent();

  @override
  List<Object?> get props => [];
}

class FetchProducts extends ProductsEvent {
  final bool loadMore;

  const FetchProducts({this.loadMore = false});

  @override
  List<Object?> get props => [loadMore];
}
