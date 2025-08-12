import 'package:flutter/material.dart';
import 'package:pokaktechnologiestask/view/loginpage.dart';
import 'package:pokaktechnologiestask/view/singleproductscreen.dart';
import 'package:provider/provider.dart';

import '../controller/product_provider.dart';
import '../model/productmodal.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  Future<void> _refreshProducts(BuildContext context) async {
    await Provider.of<ProductProvider>(context, listen: false).getProducts();
  }

  @override
  Widget build(BuildContext context) {
    final provider=Provider.of<ProductProvider>(context,listen: false);
    return Scaffold(

        appBar: AppBar(leading:Icon(Icons.shopping_bag),title: Text("Product"),actions: [IconButton(onPressed: (){
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen()));

        }, icon: Icon(Icons.logout))],),
        body: FutureBuilder(future: provider.getProducts(),
            builder: (context,snapshot){
              return Consumer<ProductProvider>(builder: (context,provider,_){
                if(provider.isLoading){
                  return Center(child: CircularProgressIndicator(),);
                }
                return RefreshIndicator(
                  onRefresh: () => _refreshProducts(context),


                  child: GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,

                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.7,
                  ),

                      itemBuilder: (context,index){
                        UserModel product=provider.products[index];
                        return GestureDetector(

                          onTap: () {

                            print("product${product.id}");
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ProductDetailScreen(productId: product.id),
                              ),
                            );
                          },

                          child: Card(
                            elevation: 4,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            child: Column(
                              children: [
                                Expanded(child:
                                Image.network(product.image,fit: BoxFit.contain,)),

                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(product.title,maxLines: 2,overflow: TextOverflow.ellipsis),
                                ),
                                Text("\$${product.price.toStringAsFixed(2)}",style: TextStyle(fontWeight: FontWeight.bold),),
                                SizedBox(height: 5,)
                              ],
                            ),

                          ),
                        );
                      }),
                );
              });
            })

    );
  }
}
