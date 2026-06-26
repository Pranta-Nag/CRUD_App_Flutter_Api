class Urls {
  static String _baseUrl = 'https://crud-api-ostad-live.onrender.com/api/v1';
  static String readProduct = '$_baseUrl/ReadProduct';
  static String createProduct = '$_baseUrl/CreateProduct';
  static String deleteProduct(String id) => '$_baseUrl/DeleteProduct/$id';
  static String updateProduct(String id) => '$_baseUrl/UpdateProduct/$id';

}