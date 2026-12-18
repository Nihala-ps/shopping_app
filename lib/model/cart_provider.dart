import 'package:flutter/material.dart';
import 'package:my_first_app/model/provider_model.dart';

class CartProvider extends ChangeNotifier {
  List<Cartmodel> products = [
    Cartmodel(
      id: 1,
      name: 'Solid Medium Structured Shoulder Bag',
      price: 999,
      image: 'assets/bags.jpg',
      description:
          " Large, open-top bags featuring parallel handles, designed for shopping, work, or daily errands. flexible container with an opening at the top, used to carry, store, or hold items. It is typically made from materials such as cloth, leather, canvas, paper, or plastic",
    ),
    Cartmodel(
      id: 2,
      name: 'Shoes',
      price: 999,
      image: 'assets/shoes.png',
      description:
          "Comfortable, durable and timeless—its number one for a reason. The Air Force 1 pairs its classic silhouette with genuine and synthetic leather for a crisp clean look Genuine and synthetic leather upper with perforated toe box is breathable and comfortable.",
    ),
    Cartmodel(
      id: 3,
      name: 'Co-Ord Set',
      price: 999,
      image: 'assets/women.jpg',
      description:
          "A corset dress combines a structured, waist-defining bodice—often built with boning, seams, or lacing—with a flowing, fitted, or tiered skirt for an hourglass silhouette. Modern versions range from soft, everyday cotton or chiffon pieces to formal lace, satin, and velvet eveningwear.",
    ),
    Cartmodel(
      id: 4,
      name: 'Casual Shirt',
      price: 999,
      image: 'assets/men4.jpg',
      description:
          "Men’s clothing centers on coordinated separates and structured sets—from casual tees and chinos to tailored suits and Indian ethnic wear—built around occasion, climate, and fit",
    ),
  ];

  List<Cartmodel> cartItems = [];

  // Add product to cart
  void addToCart(Cartmodel product) {
    int index = cartItems.indexWhere((item) => item.id == product.id);

    if (index != -1) {
      cartItems[index].quantity++;
    } else {
      cartItems.add(
        Cartmodel(
          id: product.id,
          name: product.name,
          price: product.price,
          image: product.image,
          description: product.description,
        ),
      );
    }

    notifyListeners();
  }

  // Increase quantity
  void incrementQuantity(Cartmodel product) {
    product.quantity++;
    notifyListeners();
  }

  // Decrease quantity
  void decrementQuantity(Cartmodel product) {
    if (product.quantity > 1) {
      product.quantity--;
    } else {
      cartItems.remove(product);
    }

    notifyListeners();
  }

  // Remove product completely
  void removeFromCart(Cartmodel product) {
    cartItems.remove(product);
    notifyListeners();
  }

  double get totalPrice {
    double total = 0;

    for (var item in cartItems) {
      total += item.price! * item.quantity;
    }

    return total;
  }
}
