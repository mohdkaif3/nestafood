import 'package:flutter/material.dart';
import '../../../../data/models/menu_item_model.dart';

class MenuItemCard extends StatelessWidget {
  final MenuItem menuItem;
  final int cartQuantity;
  final VoidCallback onAddToCart;
  final Function(int) onUpdateCart;

  const MenuItemCard({
    super.key,
    required this.menuItem,
    required this.cartQuantity,
    required this.onAddToCart,
    required this.onUpdateCart,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Item Image
          Container(
            height: 120,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12)),
              color: Colors.grey[200],
              image: DecorationImage(
                image: AssetImage(menuItem.imageUrl),
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                // Vegetarian and Spicy badges
                Positioned(
                  top: 8,
                  left: 8,
                  child: Row(
                    children: [
                      if (menuItem.isVegetarian)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'VEG',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      if (menuItem.isSpicy) ...[
                        const SizedBox(width: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'SPICY',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Item Details
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Text content section
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        menuItem.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        menuItem.description,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),

                  // Price and cart button section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '\$${menuItem.price.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      _buildAddToCartButton(context),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddToCartButton(BuildContext context) {
    const double size = 32.0;
    const double iconSize = 16.0;
    final Color primaryColor = Theme.of(context).primaryColor;


    if (cartQuantity == 0) {
      // 1. SHOW SINGLE ADD ICON
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: primaryColor,
          shape: BoxShape.circle,
        ),
        child: IconButton(
          icon: const Icon(Icons.add, color: Colors.white, size: iconSize),
          padding: EdgeInsets.zero,
          constraints: BoxConstraints.tightFor(width: size, height: size),
          onPressed: onAddToCart,
        ),
      );
    } else {
      // 2. SHOW QUANTITY STEPPER (MINUS, QUANTITY, PLUS)
      return ClipRRect(
        borderRadius: BorderRadius.circular(size / 2),
        child: Container(
          height: size,
          // Set color explicitly for the whole control
          color: primaryColor,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Minus Button (Left side)
              GestureDetector(
                onTap: () => onUpdateCart(cartQuantity - 1),
                child: Container(
                  width: size,
                  height: size,
                  // Background color is handled by the parent ClipRRect container,
                  // ensuring seamless color across the row.
                  child: const Icon(
                    Icons.remove,
                    color: Colors.white,
                    size: iconSize,
                  ),
                ),
              ),

              // Quantity Text (Central non-clickable part)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  cartQuantity.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),

              // Add Button (Right side)
              GestureDetector(
                onTap: () => onUpdateCart(cartQuantity + 1),
                child: Container(
                  width: size,
                  height: size,
                  child: const Icon(
                    Icons.add,
                    color: Colors.white,
                    size: iconSize,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
}
