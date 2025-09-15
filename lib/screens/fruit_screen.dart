import 'package:flutter/material.dart';
import 'package:get/get.dart';   
import 'package:sort/model/product_model.dart';
import 'package:sort/screens/cart_screen.dart';

class FruitScreen extends StatefulWidget {
  const FruitScreen({super.key});

  @override
  State<FruitScreen> createState() => _FruitScreenState();
}

class _FruitScreenState extends State<FruitScreen> {
  List<ProductModel> cart = [];

  void addCart(ProductModel product) {
    cart.add(product);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          IconButton(
            onPressed: () {
              Get.to(() => CartScreen(cart: cart)); 
            },
            icon: const Icon(Icons.local_grocery_store_sharp),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: ProductModel.pro.length,
              itemBuilder: (context, index) {
                var p = ProductModel.pro[index];
                return ListTile(
                  title: Text(p.name),
                  subtitle: Text(p.price.toString()),
                  trailing: TextButton(
                    onPressed: () {
                      setState(() {
                        addCart(p);
                      });
                    },
                    child: const Text('Add to cart'),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
