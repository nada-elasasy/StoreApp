import 'package:flutter/material.dart';
import 'package:store_app/models/product.dart';
import 'package:store_app/services/store_api.dart';

class ProductFormPage extends StatefulWidget {
  const ProductFormPage({super.key, this.product, required this.categories});

  /// Null when adding a new product.
  final Product? product;
  final List<String> categories;

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.product?.title);
  late final _price = TextEditingController(
    text: widget.product?.price.toString(),
  );
  late final _description = TextEditingController(
    text: widget.product?.description,
  );
  late final _image = TextEditingController(text: widget.product?.image);
  late String? _category = widget.product?.category;
  bool _saving = false;

  @override
  void dispose() {
    _title.dispose();
    _price.dispose();
    _description.dispose();
    _image.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final draft = Product(
      id: widget.product?.id ?? 0,
      title: _title.text.trim(),
      price: double.parse(_price.text.trim()),
      description: _description.text.trim(),
      image: _image.text.trim(),
      category: _category!,
      rating: widget.product?.rating,
    );
    try {
      final api = StoreApi();
      final saved = widget.product == null
          ? await api.addProduct(draft)
          : await api.updateProduct(draft);
      if (mounted) Navigator.pop(context, saved);
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not save the product')),
      );
    }
  }

  String? _required(String? value) =>
      value == null || value.trim().isEmpty ? 'Required' : null;

  Widget _field(
    TextEditingController controller,
    String label, {
    int lines = 1,
    TextInputType? type,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        maxLines: lines,
        keyboardType: type,
        validator: validator ?? _required,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final adding = widget.product == null;
    return Scaffold(
      appBar: AppBar(title: Text(adding ? 'Add product' : 'Edit product')),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _field(_title, 'Product name'),
              _field(
                _price,
                'Price',
                type: const TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  final price = double.tryParse(value?.trim() ?? '');
                  return price == null || price <= 0
                      ? 'Enter a valid price'
                      : null;
                },
              ),
              DropdownButtonFormField<String>(
                initialValue: _category,
                isExpanded: true,
                items: [
                  for (final category in widget.categories)
                    DropdownMenuItem(value: category, child: Text(category)),
                ],
                onChanged: (value) => _category = value,
                validator: _required,
                decoration: const InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              _field(_description, 'Description', lines: 3),
              _field(_image, 'Image URL', type: TextInputType.url),
              FilledButton(
                onPressed: _saving ? null : _save,
                child: _saving
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(adding ? 'Add' : 'Save changes'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
