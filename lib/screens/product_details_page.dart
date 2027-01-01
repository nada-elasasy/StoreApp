import 'package:flutter/material.dart';
import 'package:store_app/models/product.dart';
import 'package:store_app/screens/product_form_page.dart';

class ProductDetailsPage extends StatefulWidget {
  const ProductDetailsPage({
    super.key,
    required this.product,
    required this.categories,
    required this.onSaved,
  });

  final Product product;
  final List<String> categories;
  final void Function(Product oldProduct, Product newProduct) onSaved;

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  late Product _product = widget.product;

  Future<void> _edit() async {
    final saved = await Navigator.push<Product>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            ProductFormPage(product: _product, categories: widget.categories),
      ),
    );
    if (saved == null || !mounted) return;
    widget.onSaved(_product, saved);
    setState(() => _product = saved);
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Product updated')));
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Details')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 280,
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Image.network(
              _product.image,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) =>
                  const Icon(Icons.image_not_supported_outlined, size: 64),
            ),
          ),
          const SizedBox(height: 16),
          Text(_product.title, style: text.titleLarge),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                '\$${_product.price.toStringAsFixed(2)}',
                style: text.headlineSmall,
              ),
              const Spacer(),
              if (_product.rating != null) ...[
                const Icon(Icons.star, color: Colors.amber),
                Text(' ${_product.rating}'),
              ],
            ],
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: Chip(label: Text(_product.category)),
          ),
          const SizedBox(height: 8),
          Text(_product.description, style: text.bodyLarge),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: _edit,
            icon: const Icon(Icons.edit),
            label: const Text('Edit product'),
          ),
        ],
      ),
    );
  }
}
