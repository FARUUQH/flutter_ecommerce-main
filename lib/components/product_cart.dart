import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/models/product_model.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;

  final VoidCallback? onTap;
  const ProductCard({super.key, required this.product, this.onTap});

  @override
  Widget build(BuildContext context) {
    
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 400,
        width: 200,

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.0),
          color: Colors.white,

          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // =========================
            // IMAGE PRODUCT
            // =========================
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10),
                  ),

                  child: AspectRatio(

                    aspectRatio: 1,

                    child: Image.network(
                      'https://picsum.photos/seed/headphone/300/300',

                      fit: BoxFit.cover,

                      // Loading
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) {
                          return child;
                        }

                        return Container(
                          color: Colors.white,

                          child: const Center(
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.green,
                            ),
                          ),
                        );
                      },

                      // Error
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.white,

                          child: const Center(
                            child: Icon(
                              Icons.image_not_supported,
                              color: Colors.grey,
                              size: 40,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                // =========================
                // DISCOUNT
                // =========================
                if (product.discountPercent > 0)
                Positioned(
                  top: 6,
                  left: 6,

                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 3,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.redAccent,
                      borderRadius: BorderRadius.circular(10),
                    ),

                    child: Text(
                      '${product.discountPercent}%',

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                // =========================
                // GRATIS ONGKIR
                // =========================
                if (product.isFreeShipping)
                Positioned(
                  bottom: 0,
                  right: 0,
                  left: 0,

                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 3,
                      horizontal: 6,
                    ),

                    decoration: const BoxDecoration(color: Colors.green),

                    child: Row(
                      mainAxisSize: MainAxisSize.min,

                      children: const [
                        Icon(
                          Icons.local_shipping,
                          color: Colors.white,
                          size: 11,
                        ),

                        SizedBox(width: 3),

                        Text(
                          'Gratis Ongkir',

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // =========================
            // DETAIL PRODUCT
            // =========================
            Padding(
              padding: const EdgeInsets.all(8.0),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  // PRODUCT NAME
                   Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 5.0),

                  // NEW PRICE
                  Text(
                    product.productPrice.toString(),
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: Colors.black,
                    ),
                  ),

                  // OLD PRICE
                  if (product.originalPrice != null )
                    Text(
                      'Rp ${product.originalPrice.toString()}',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Colors.grey,
                        decoration: TextDecoration.lineThrough,
                        decorationColor: Colors.grey,
                      ),
                    ),

                  const SizedBox(height: 5),

                  // RATING + TERJUAL
                  Row(
                    children: [
                      // ⭐ STAR
                      const Icon(Icons.star, color: Colors.amber, size: 15),

                      const SizedBox(width: 3),

                      // RATING
                      Text(
                        product.rating.toString(),
                        style: const TextStyle( fontSize: 11, color: Colors.black87),
                        overflow: TextOverflow.ellipsis,
                        
                      ),

                      const SizedBox(width: 6),

                      // SEPARATOR
                      Text(
                        '|${product.sold} terjual',
                        style: const TextStyle(color: Colors.grey, fontSize: 11),
                      ),

                      const SizedBox(width: 6),

                      // TERJUAL
                      if (product.sold > 0)
                      Expanded(
                        child: Text(
                          '${product.sold} terjual',
                          style: const TextStyle(color: Colors.grey, fontSize: 11),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  // =========================
                  // LOCATION
                  // =========================
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        color: Colors.grey,
                        size: 14,
                      ),

                      const SizedBox(width: 3),

                      const Text(
                        'Jakarta',

                        style: TextStyle(color: Colors.grey, fontSize: 11),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}