import 'package:flutter/material.dart';
import 'package:sort/model/product_model.dart';

class CartScreen extends StatefulWidget {
  final List<ProductModel> cart; 
  const CartScreen({super.key, required this.cart});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.cart.isEmpty
          ? Center(child: Text('Cart is empty'))
          : ListView.builder(
              itemCount: widget.cart.length,
              itemBuilder: (context, index) {
                var cart = widget.cart[index];
                return ListTile(
                  title: Text(cart.name),
                  trailing: Text(cart.price.toString()),
                );
              },
            ),
    );
  }
}
