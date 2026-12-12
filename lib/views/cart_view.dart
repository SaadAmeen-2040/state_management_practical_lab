// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/cart_controller.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    final CartController cartController = Get.put(CartController());

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Shopping Cart Example'),
          centerTitle: true,
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          bottom: TabBar(
            tabs: [
              const Tab(icon: Icon(Icons.store), text: 'Products'),
              Tab(
                icon: Obx(
                  () => Badge(
                    label: Text('${cartController.totalItemCount}'),
                    isLabelVisible: cartController.totalItemCount > 0,
                    child: const Icon(Icons.shopping_cart),
                  ),
                ),
                text: 'Cart',
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Products List Tab
            _buildProductsList(context, cartController),
            // Shopping Cart Tab
            _buildCartSummary(context, cartController),
          ],
        ),
      ),
    );
  }

  Widget _buildProductsList(BuildContext context, CartController cartController) {
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: cartController.availableProducts.length,
      itemBuilder: (context, index) {
        final product = cartController.availableProducts[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
              child: Text(
                product.icon,
                style: const TextStyle(fontSize: 22),
              ),
            ),
            title: Text(
              product.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
            trailing: Obx(() {
              final inCart = cartController.isInCart(product.id);
              final qty = cartController.getQuantity(product.id);

              return inCart
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove_circle_outline),
                          onPressed: () =>
                              cartController.decrementQuantity(product.id),
                        ),
                        Text(
                          '$qty',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add_circle_outline),
                          onPressed: () =>
                              cartController.incrementQuantity(product.id),
                        ),
                      ],
                    )
                  : ElevatedButton.icon(
                      onPressed: () => cartController.addToCart(product),
                      icon: const Icon(Icons.add_shopping_cart, size: 18),
                      label: const Text('Add'),
                    );
            }),
          ),
        );
      },
    );
  }

  Widget _buildCartSummary(BuildContext context, CartController cartController) {
    return Obx(() {
      if (cartController.cartItems.isEmpty) {
        return const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey),
              SizedBox(height: 16),
              Text(
                'Your cart is empty',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            ],
          ),
        );
      }

      final items = cartController.cartItems.values.toList();

      return Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final cartItem = items[index];
                final product = cartItem.product;

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Text(
                      product.icon,
                      style: const TextStyle(fontSize: 28),
                    ),
                    title: Text(product.name),
                    subtitle: Text(
                      '\$${product.price.toStringAsFixed(2)} x ${cartItem.quantity} = \$${cartItem.totalPrice.toStringAsFixed(2)}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: () =>
                              cartController.decrementQuantity(product.id),
                        ),
                        Text(
                          '${cartItem.quantity}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () =>
                              cartController.incrementQuantity(product.id),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () =>
                              cartController.removeFromCart(product.id),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Items: ${cartController.totalItemCount}',
                        style: const TextStyle(fontSize: 16),
                      ),
                      Text(
                        'Total: \$${cartController.totalPrice.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: cartController.clearCart,
                          child: const Text('Clear Cart'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Get.snackbar(
                              'Checkout Success',
                              'Total Paid: \$${cartController.totalPrice.toStringAsFixed(2)}',
                              snackPosition: SnackPosition.BOTTOM,
                              backgroundColor: Colors.green,
                              colorText: Colors.white,
                            );
                            cartController.clearCart();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Theme.of(context).colorScheme.primary,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Checkout'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    });
  }
}
