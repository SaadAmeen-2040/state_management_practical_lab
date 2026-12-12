import 'package:get/get.dart';
import '../models/product.dart';

class CartController extends GetxController {
  final List<Product> availableProducts = [
    Product(
      id: '1',
      name: 'Wireless Headphones',
      price: 59.99,
      icon: '🎧',
    ),
    Product(
      id: '2',
      name: 'Smart Watch',
      price: 129.99,
      icon: '⌚',
    ),
    Product(
      id: '3',
      name: 'Gaming Mouse',
      price: 39.99,
      icon: '🖱️',
    ),
    Product(
      id: '4',
      name: 'Mechanical Keyboard',
      price: 89.99,
      icon: '⌨️',
    ),
  ];

  var cartItems = <String, CartItem>{}.obs;

  void addToCart(Product product) {
    if (cartItems.containsKey(product.id)) {
      cartItems[product.id]!.quantity++;
      cartItems.refresh();
    } else {
      cartItems[product.id] = CartItem(product: product);
    }
  }

  void removeFromCart(String productId) {
    cartItems.remove(productId);
  }

  void incrementQuantity(String productId) {
    if (cartItems.containsKey(productId)) {
      cartItems[productId]!.quantity++;
      cartItems.refresh();
    }
  }

  void decrementQuantity(String productId) {
    if (cartItems.containsKey(productId)) {
      if (cartItems[productId]!.quantity > 1) {
        cartItems[productId]!.quantity--;
        cartItems.refresh();
      } else {
        removeFromCart(productId);
      }
    }
  }

  void clearCart() {
    cartItems.clear();
  }

  int get totalItemCount {
    return cartItems.values.fold(0, (sum, item) => sum + item.quantity);
  }

  double get totalPrice {
    return cartItems.values.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  bool isInCart(String productId) {
    return cartItems.containsKey(productId);
  }

  int getQuantity(String productId) {
    return cartItems[productId]?.quantity ?? 0;
  }
}
