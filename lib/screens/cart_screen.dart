import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Cart')),
      body: Consumer<CartProvider>(builder: (context, cart, _) {
        if (cart.itemCount == 0) return const Center(child: Text('Your cart is empty. Add food from the menu.'));
        return Column(children: [
          Expanded(child: ListView(padding: const EdgeInsets.all(16),
            children: cart.cartFoods.map((food) {
              final quantity = cart.quantityOf(food.id);
              return Card(margin: const EdgeInsets.only(bottom: 12), child: ListTile(
                leading: Text(food.emoji, style: const TextStyle(fontSize: 30)),
                title: Text(food.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('₹${food.price.toStringAsFixed(0)} × $quantity'),
                trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                  IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: () => cart.removeOne(food)),
                  Text('$quantity'),
                  IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: () => cart.add(food)),
                  IconButton(icon: const Icon(Icons.delete_outline, color: Colors.red), onPressed: () => cart.removeAll(food.id)),
                ]),
              ));
            }).toList())),
          Container(padding: const EdgeInsets.all(20), color: Colors.white, child: Column(children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              const Text('Total', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text('₹${cart.total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ]),
            const SizedBox(height: 12),
            SizedBox(width: double.infinity, child: FilledButton.icon(
              icon: const Icon(Icons.check_circle_outline), label: const Text('Place demo order'),
              onPressed: () {
                final total = cart.total;
                cart.clear();
                showDialog(context: context, builder: (_) => AlertDialog(
                  title: const Text('Order confirmed!'),
                  content: Text('Demo order placed. Total: ₹${total.toStringAsFixed(2)}\\nNo payment or server order was processed.'),
                  actions: [TextButton(onPressed: () { Navigator.pop(context); Navigator.pop(context); },
                    child: const Text('Done'))],
                ));
              })),
          ])),
        ]);
      }),
    );
  }
}
