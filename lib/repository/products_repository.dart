import 'package:api_project/domain/models/products_model.dart';
import 'package:api_project/services/products_service.dart';

class ProductsRepository extends ProductsService {
  final WCProductsService _wcProductsService = WCProductsService();

  @override
  Future<ProductsModel> getProducts(int skip, int limit) async {
    return _wcProductsService.getProducts(skip, limit);
  }
}
