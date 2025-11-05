import 'package:flutter/material.dart';
import '../../domain/models/skincare_routine.dart';

class ProductCard extends StatelessWidget {
  final SkincareProduct product;
  final int step;

  const ProductCard({
    Key? key,
    required this.product,
    required this.step,
  }) : super(key: key);

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'cleanser':
      case 'first cleanser':
        return Icons.soap;
      case 'toner':
        return Icons.water_drop;
      case 'serum':
      case 'treatment':
        return Icons.science;
      case 'moisturizer':
      case 'night moisturizer':
        return Icons.air;
      case 'sunscreen':
        return Icons.wb_sunny;
      case 'exfoliant':
        return Icons.auto_fix_high;
      default:
        return Icons.face;
    }
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'cleanser':
      case 'first cleanser':
        return Colors.blue;
      case 'toner':
        return Colors.cyan;
      case 'serum':
      case 'treatment':
        return Colors.purple;
      case 'moisturizer':
      case 'night moisturizer':
        return Colors.teal;
      case 'sunscreen':
        return Colors.orange;
      case 'exfoliant':
        return Colors.pink;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final categoryColor = _getCategoryColor(product.category);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ExpansionTile(
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: categoryColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Text(
            '$step',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: categoryColor,
            ),
          ),
        ),
        title: Text(
          product.name,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Row(
          children: [
            Icon(
              _getCategoryIcon(product.category),
              size: 16,
              color: categoryColor,
            ),
            const SizedBox(width: 6),
            Text(
              product.category,
              style: TextStyle(
                color: categoryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Description',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  product.description,
                  style: const TextStyle(fontSize: 14, height: 1.5),
                ),
                const SizedBox(height: 16),
                const Text(
                  'How to Use',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.teal, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          product.usage,
                          style: const TextStyle(fontSize: 14, height: 1.5),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Benefits',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: product.benefits
                      .map((benefit) => Chip(
                            label: Text(benefit),
                            backgroundColor: categoryColor.withOpacity(0.1),
                            labelStyle: TextStyle(
                              color: categoryColor,
                              fontSize: 12,
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                          ))
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
