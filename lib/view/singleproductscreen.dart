import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controller/product_provider.dart';
import '../model/productmodal.dart';


class ProductDetailScreen extends StatefulWidget {
  final int productId;

  const ProductDetailScreen({super.key, required this.productId});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
   Future<UserModel>? futureProduct;

  @override
  void initState() {
    super.initState();
    futureProduct =Provider.of<ProductProvider>(context, listen: false)
        .getProductById(widget.productId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Product Detail")),
      body: FutureBuilder<UserModel>(
        future: futureProduct,
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }
          else if (!snapshot.hasData) {
            return Center(child: Text("No product found"));
          }

          final product = snapshot.data!;
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(product.image, height: 200),
                SizedBox(height: 16),
                Text(product.title, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text("\$${product.price}", style: TextStyle(fontSize: 20)),
                SizedBox(height: 8),
                Text(product.description),
              ],
            ),
          );
        },
      ),
    );
  }
}
