import 'package:flutter/material.dart';
import 'package:store_app/models/product.dart';
import 'package:store_app/screens/product_details_page.dart';
import 'package:store_app/screens/product_form_page.dart';
import 'package:store_app/services/store_api.dart';
import 'package:store_app/widgets/product_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _api = StoreApi();
  List<Product> _products = [];
  String? _category;
  String _query = '';
  final _search = TextEditingController();
  bool _loading = true;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final products = await _api.getProducts();
      if (!mounted) return;
      setState(() {
        _products = products;
        _failed = false;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _failed = true;
        _loading = false;
      });
    }
  }

  List<String> get _categories =>
      _products.map((p) => p.category).toSet().toList()..sort();

  Future<void> _addProduct() async {
    final saved = await Navigator.push<Product>(
      context,
      MaterialPageRoute(
        builder: (_) => ProductFormPage(categories: _categories),
      ),
    );
    if (saved == null || !mounted) return;
    // The demo API does not store changes, so the list is updated here.
    _search.clear();
    setState(() {
      _products = [saved, ..._products];
      _category = null;
      _query = '';
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Product added')));
  }

  void _openDetails(Product product) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => ProductDetailsPage(
          product: product,
          categories: _categories,
          onSaved: (oldProduct, newProduct) => setState(() {
            _products = [
              for (final p in _products)
                identical(p, oldProduct) ? newProduct : p,
            ];
          }),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Trend'), centerTitle: true),
      floatingActionButton: _products.isEmpty
          ? null
          : FloatingActionButton.extended(
              onPressed: _addProduct,
              icon: const Icon(Icons.add),
              label: const Text('Add product'),
            ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (_failed && _products.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off, size: 64),
            const SizedBox(height: 12),
            const Text('Could not load products'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () {
                setState(() => _loading = true);
                _load();
              },
              child: const Text('Try again'),
            ),
          ],
        ),
      );
    }
    final query = _query.trim().toLowerCase();
    final visible = _products
        .where((p) => _category == null || p.category == _category)
        .where((p) => p.title.toLowerCase().contains(query))
        .toList();
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
          child: TextField(
            controller: _search,
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: 'Search products',
              prefixIcon: const Icon(Icons.search),
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
          ),
        ),
        SizedBox(
          height: 48,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            children: [
              for (final category in <String?>[null, ..._categories])
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(category ?? 'All'),
                    selected: _category == category,
                    onSelected: (_) => setState(() => _category = category),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: _load,
            child: GridView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 88),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 220,
                childAspectRatio: 0.72,
              ),
              itemCount: visible.length,
              itemBuilder: (context, index) => ProductCard(
                product: visible[index],
                onTap: () => _openDetails(visible[index]),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
