import 'dart:convert';
import 'package:crudapp/model/product_model.dart';
import 'package:crudapp/utils/urls/urls.dart';
import 'package:http/http.dart' as http;

class ProductController {
  List<Data> products = [];
  bool isLoading = false;

  Future getProduct() async {
    isLoading = true;
    final response = await http.get(Uri.parse(Urls.readProduct));
    isLoading = false;
    print(response.body);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      ProductModel productModel = ProductModel.fromJson(data);
      products = productModel.data ?? [];
    }
  }

  Future<bool> deleteProduct(String productID) async {
    isLoading = true;
    final response = await http.get(Uri.parse(Urls.deleteProduct(productID)));
    isLoading = false;
    print(response.body);
    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }

  Future<bool> createProduct(Data data) async {
    isLoading = true;
    final response = await http.post(
      Uri.parse(Urls.createProduct),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        "ProductName": data.productName,
        "ProductCode": DateTime.now().microsecondsSinceEpoch,
        "Img": data.img,
        "Qty": data.qty,
        "UnitPrice": data.unitPrice,
        "TotalPrice": data.totalPrice
      }),
    );
    isLoading = false;

    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }

  Future<bool> updateProduct(Data data) async {
    isLoading = true;

    final response = await http.post(
      Uri.parse(Urls.updateProduct(data.sId!)),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(
        {
          "ProductName": data.productName,
          "ProductCode": data.productCode,
          "Img": data.img,
          "Qty": data.qty,
          "UnitPrice": data.unitPrice,
          "TotalPrice": data.totalPrice,
        },
      ),
    );

    isLoading = false;

    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }
}
