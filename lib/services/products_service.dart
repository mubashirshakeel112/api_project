import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:api_project/constant/endpoints.dart';
import 'package:api_project/domain/models/products_model.dart';
import 'package:api_project/extension.dart';
import 'package:api_project/infrastructure/api_exception.dart';
import 'package:http/http.dart' as http;

abstract class ProductsService {
  Future<ProductsModel> getProducts(int skip, int limit);
}

class WCProductsService extends ProductsService {
  @override
  Future<ProductsModel> getProducts(int skip, int limit) async {
    try {
      Map<String, dynamic> queryParameters = {'skip': skip.toString(), 'limit': limit.toString()};
      Uri uri = Uri.parse(Endpoints.products).replace(queryParameters: queryParameters);
      http.Response response = await http.get(uri);
      if (response.isApiSuccessful) {
        Map<String, dynamic> res = jsonDecode(response.body);
        return ProductsModel.fromJson(res);
      } else {
        throw ApiException('GET', response.statusCode, response.body);
      }
    } on SocketException {
      throw Exception('No Internet Connection');
    } on TimeoutException {
      throw Exception('Please Try Again');
    } catch (e) {
      rethrow;
    }
  }
}
