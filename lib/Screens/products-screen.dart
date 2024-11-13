import 'package:assisgmentbasma/Providers/products-provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Products Page'),
      ),
      body: Consumer<Productprovider>(
        builder: (context, productProvider, child) {
          var productObject = productProvider.productmodel;
          if (productObject == null) {
            productProvider.fetchproduct();
            return Center(child: CircularProgressIndicator());
          } else {
            return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.60,
                crossAxisSpacing: 1,
                mainAxisSpacing: 4,
              ),
              padding: EdgeInsets.all(10),
              itemCount: productObject.data.length,
              itemBuilder: (context, index) {
                var product = productObject.data[index];
                return Card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.network(
                        product['image'] ?? "No Image",
                        fit: BoxFit.cover,
                        height: 120,
                        width: double.infinity,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          product['name'] ?? "No Name",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text(
                          '\$${product['price']?.toString() }',
                          style: TextStyle(color: Colors.green),
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}