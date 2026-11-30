import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/verido/Widgets/Card.dart';
import 'package:flutter_erp/apps/verido/Widgets/Drawer.dart';
import 'package:flutter_erp/apps/verido/Widgets/MyAppBar.dart';

import '../data/product_repository.dart';
import '../models/product.dart';

class Assignment5 extends StatefulWidget {
  const Assignment5({super.key});

  @override
  State<Assignment5> createState() => _Assignment5State();
}

class _Assignment5State extends State<Assignment5> {
  final ProductRepository _repository = ProductRepository();

  late Future<List<Product>> _productsQuery;

  @override
  void initState() {
    super.initState();
    _productsQuery = _repository.getProducts();
  }

  void _reloadProducts() {
    setState(() {
      _productsQuery = _repository.getProducts();
    });
  }

  Future<bool> _confirmDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete This Card?'),
          content: const Text(
            "This will delete the card from today's list.",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    return confirmed ?? false;
  }

  void _deleteProduct(List<Product> products, Product product) {
    setState(() {
      products.removeWhere((item) => item.id == product.id);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${product.title} deleted')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(),
      drawer: SizedBox(
        width: MediaQuery.sizeOf(context).width * 0.65,
        child: DrawerWidget(),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 20),
        child: FutureBuilder<List<Product>>(
          future: _productsQuery,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Error: ${snapshot.error}'),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _reloadProducts,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            final products = snapshot.data!;

            if (products.isEmpty) {
              return const Center(child: Text('No products available.'));
            }

            return ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];

                return Dismissible(
                  key: ValueKey(product.id),
                  direction: DismissDirection.endToStart,
                  confirmDismiss: (_) => _confirmDelete(),
                  onDismissed: (_) => _deleteProduct(products, product),
                  background: Container(
                    color: Colors.red.shade300,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 24),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  child: MyCard(
                    title: product.title,
                    description: product.description,
                    image: 'assets/smash3.jpg',
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
