import 'package:flutter/material.dart';
import 'package:untitled3/app_state.dart';

class CartPage extends StatefulWidget {
  final List<Map<String, dynamic>> cart;

  const CartPage({super.key, required this.cart});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    final total = _calcTotal();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lime[900],
        title: const Text('Your Cart'),
        actions: [
          if (widget.cart.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_forever),
              tooltip: 'Clear Cart',
              onPressed: _confirmClearCart,
            ),
        ],
      ),
      body: widget.cart.isEmpty
          ? _emptyCart()
          : Column(
        children: [
          Expanded(child: _cartList()),
          _totalSection(total),
        ],
      ),
    );
  }

  // ---------------- UI Parts ----------------

  Widget _emptyCart() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.shopping_cart_outlined,
              size: 60, color: Colors.grey.shade400),
          const SizedBox(height: 20),
          Text('Your cart is empty',
              style: TextStyle(fontSize: 18, color: Colors.grey.shade600)),
          const SizedBox(height: 10),
          Text('Add items to your cart to see them here',
              style: TextStyle(color: Colors.grey.shade500)),
        ],
      ),
    );
  }

  Widget _cartList() {
    return ListView.builder(
      itemCount: widget.cart.length,
      itemBuilder: (context, index) {
        final item = widget.cart[index];

        final image =
        (item['imageUrl'] ?? item['image'] ?? '').toString();
        final priceText = (item['price'] ?? '').toString();
        final name = (item['name'] ?? '').toString();
        final qty = (item['quantity'] ?? 1) as int;

        final unitPrice = _parsePrice(priceText);
        final lineTotal = unitPrice * qty;

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            leading: image.startsWith('http')
                ? Image.network(image,
                width: 60, height: 60, fit: BoxFit.cover)
                : Image.asset(image,
                width: 60, height: 60, fit: BoxFit.cover),
            title: Text(name),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(priceText),
                const SizedBox(height: 4),
                Text('Subtotal: ${lineTotal.toStringAsFixed(2)}\$'),
              ],
            ),
            isThreeLine: true,
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove, size: 18),
                      onPressed: () => _decrease(index),
                    ),
                    Text('$qty',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    IconButton(
                      icon: const Icon(Icons.add, size: 18),
                      onPressed: () => _increase(index),
                    ),
                  ],
                ),
                IconButton(
                  icon: Icon(Icons.delete, color: Colors.red.shade400),
                  onPressed: () => _removeItem(index),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _totalSection(double total) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text('Total',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          Text('${total.toStringAsFixed(2)}\$',
              style:
              const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  // ---------------- Logic ----------------

  double _calcTotal() {
    double sum = 0.0;
    for (final item in widget.cart) {
      final unitPrice = _parsePrice((item['price'] ?? '').toString());
      final qty = (item['quantity'] ?? 1) as int;
      sum += unitPrice * qty;
    }
    return sum;
  }

  double _parsePrice(String priceText) {
    final cleaned = priceText
        .replaceAll('Price:', '')
        .replaceAll('\$', '')
        .replaceAll('₪', '')
        .trim();
    return double.tryParse(cleaned) ?? 0.0;
  }

  void _increase(int index) {
    setState(() {
      widget.cart[index]['quantity'] =
          ((widget.cart[index]['quantity'] ?? 1) as int) + 1;
    });
  }

  void _decrease(int index) {
    setState(() {
      final qty = (widget.cart[index]['quantity'] ?? 1) as int;
      if (qty <= 1) {
        widget.cart.removeAt(index);
      } else {
        widget.cart[index]['quantity'] = qty - 1;
      }
    });
  }

  void _removeItem(int index) {
    setState(() => widget.cart.removeAt(index));
  }

  void _confirmClearCart() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Clear Cart'),
        content:
        const Text('Are you sure you want to remove all items from your cart?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                AppState.clearCart();
              });
              Navigator.pop(context);
            },
            child:
            const Text('Clear', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
