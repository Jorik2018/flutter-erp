import '../models/product.dart';
import 'product_api_client.dart';

class ProductRepository {
  final ProductApiClient _apiClient;

  ProductRepository({ProductApiClient? apiClient})
      : _apiClient = apiClient ?? ProductApiClient();

  Future<List<Product>> getProducts() {
    return _apiClient.fetchProducts();
  }
}
