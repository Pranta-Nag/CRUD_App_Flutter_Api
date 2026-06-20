import 'package:crudapp/controller/product_controller.dart';
import 'package:crudapp/model/product_model.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ProductController productController = ProductController();
  bool isLoading = false;

  Future getData() async {
    await productController.getProduct();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'CRUD App Home',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.0,
            mainAxisSpacing: 10.0,
            crossAxisSpacing: 10.0,
          ),
          itemCount: productController.products.length,
          itemBuilder: (context, index) {
            final product = productController.products[index];
            return Card(
              elevation: 2,
              shadowColor: Colors.amber.shade100,
              child: Container(
                child: Expanded(
                  child: productController.isLoading
                      ? const CircularProgressIndicator()
                      : Column(
                          children: [
                            Image.network(
                              product.img.toString(),
                              height: 120,
                              width: 100,
                            ),
                            Text(
                              product.productName.toString(),
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                                'Price: ${product.unitPrice} | Quantity: ${product.qty}'),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                IconButton(
                                  onPressed: () {},
                                  icon: const Icon(Icons.edit,
                                      color: Colors.orange),
                                ),
                                IconButton(
                                  onPressed: () {
                                    productController
                                        .deleteProduct(product.sId.toString())
                                        .then((value) {
                                      if (value) {
                                        getData();
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content:
                                                Text("Product Deleted.....!"),
                                          ),
                                        );
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content:
                                                Text("Something wrong.....!"),
                                          ),
                                        );
                                      }
                                    });
                                  },
                                  icon: const Icon(Icons.delete,
                                      color: Colors.red),
                                ),
                              ],
                            )
                          ],
                        ),
                ),
              ),
            );
          }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          productDialog();
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  productDialog() {
    TextEditingController productNameController = TextEditingController();
    TextEditingController productIMGController = TextEditingController();
    TextEditingController productQTYController = TextEditingController();
    TextEditingController productUnitPriceController = TextEditingController();
    TextEditingController productTotalPriceController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Add Product"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: productNameController,
              decoration: InputDecoration(
                labelText: 'Product Name',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            TextField(
              controller: productIMGController,
              decoration: InputDecoration(
                labelText: 'Product Img',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            TextField(
              controller: productQTYController,
              decoration: InputDecoration(
                labelText: 'QTY',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            TextField(
              controller: productUnitPriceController,
              decoration: InputDecoration(
                labelText: 'Unit Price',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            TextField(
              controller: productTotalPriceController,
              decoration: InputDecoration(
                labelText: 'Total Price',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(
              height: 10,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('Cancle'),
          ),
          ElevatedButton(
            onPressed: () {
              productController
                  .createProduct(Data(
                productName: productNameController.text,
                totalPrice: int.parse(productTotalPriceController.text),
                img: productIMGController.text,
                qty: int.parse(productQTYController.text),
                unitPrice: int.parse(productUnitPriceController.text),
              ))
                  .then((value) {
                getData();
                Navigator.pop(context);
                if (value) {
                  getData();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Product Add.....!"),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Something wrong.....!"),
                    ),
                  );
                }
              });
            },
            child: Text('Save'),
          ),
        ],
      ),
    );
  }
}
