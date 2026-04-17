import 'package:flutter/material.dart';
import '../models/product.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Cart", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Column(
        children: [
          Expanded(
            child: globalCartItems.isEmpty
                ? _buildEmptyCart() // Sepet boşsa gösterilecek widget
                : _buildCartList(), // Sepet doluysa gösterilecek widget
          ),
          _buildCheckoutButton(), // Sabit Checkout butonu
        ],
      ),
    );
  }

  // Sepet Listesi
  Widget _buildCartList() {
    return ListView.builder(
      itemCount: globalCartItems.length,
      itemBuilder: (context, index) {
        final item = globalCartItems[index];
        return ListTile(
          leading: Image.network(item.imageUrl, width: 50, fit: BoxFit.contain),
          title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text("\$${item.price}"),
          trailing: IconButton(
            icon: const Icon(Icons.remove_circle_outline, color: Colors.grey),
            onPressed: () {
              setState(() {
                globalCartItems.removeAt(index); // Ürünü sil
              });
            },
          ),
        );
      },
    );
  }

  // Boş Sepet Görünümü (Referans görseldeki gibi)
  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 20),
          const Text("Your cart is empty", style: TextStyle(fontSize: 18, color: Colors.grey)),
          const Text("Add items to start shopping", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  // Alt Kısımdaki Sabit Checkout Butonu
  Widget _buildCheckoutButton() {
    return Padding(
      padding: const EdgeInsets.all(25.0),
      child: Column(
        children: [
          const Divider(),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            height: 60,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              onPressed: globalCartItems.isEmpty ? null : () {
                 ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Processing Payment...")),
                );
              },
              child: const Text("Checkout", style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
          ),
        ],
      ),
    );
  }
}