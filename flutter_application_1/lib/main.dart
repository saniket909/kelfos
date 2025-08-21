import 'package:flutter/material.dart';

/// DATA_MODEL: Manages the application's navigation state.
///
/// This ValueNotifier holds the currently selected item's ID from the drawer,
/// allowing the main content area of the app to react to navigation changes.
class AppNavigationData extends ValueNotifier<String> {
  AppNavigationData() : super('clue');

  void selectItem(String itemId) {
    if (value != itemId) {
      value = itemId;
    }
  }
}

/// DATA_MODEL: Represents a single electronic product with its details.
class Product {
  final String name;
  final String imageUrl;
  final String quality;
  final String size;
  final String price;

  const Product({
    required this.name,
    required this.imageUrl,
    required this.quality,
    required this.size,
    required this.price,
  });
}

/// A widget that displays a grid of electronic product images and details.
class ElectronicsProductGrid extends StatelessWidget {
  const ElectronicsProductGrid({super.key});

  static const String _imageUrl =
      'https://5.imimg.com/data5/SELLER/Default/2025/2/491632340/TD/CQ/IY/24986358/polwax-differential-pressure-transmitter-dpt-wm-250x250.png';

  static final List<Product> _products = <Product>[
    Product(
      name: 'Pressure Transmitter',
      imageUrl: _imageUrl,
      quality: 'High',
      size: 'Standard',
      price: '\$120.00',
    ),
    Product(
      name: 'Temperature Sensor',
      imageUrl: _imageUrl,
      quality: 'Medium',
      size: 'Compact',
      price: '\$75.00',
    ),
    Product(
      name: 'Flow Meter',
      imageUrl: _imageUrl,
      quality: 'Premium',
      size: 'Large',
      price: '\$250.00',
    ),
    Product(
      name: 'Level Switch',
      imageUrl: _imageUrl,
      quality: 'Standard',
      size: 'Standard',
      price: '\$90.00',
    ),
    Product(
      name: 'Smart Valve',
      imageUrl: _imageUrl,
      quality: 'High',
      size: 'Large',
      price: '\$310.00',
    ),
    Product(
      name: 'Proximity Sensor',
      imageUrl: _imageUrl,
      quality: 'Medium',
      size: 'Compact',
      price: '\$45.00',
    ),
    Product(
      name: 'Data Logger',
      imageUrl: _imageUrl,
      quality: 'Premium',
      size: 'Standard',
      price: '\$180.00',
    ),
    Product(
      name: 'Motor Controller',
      imageUrl: _imageUrl,
      quality: 'High',
      size: 'Large',
      price: '\$400.00',
    ),
    Product(
      name: 'Industrial PC',
      imageUrl: _imageUrl,
      quality: 'Premium',
      size: 'Standard',
      price: '\$750.00',
    ),
    Product(
      name: 'Power Supply',
      imageUrl: _imageUrl,
      quality: 'Standard',
      size: 'Compact',
      price: '\$60.00',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.0,
        mainAxisSpacing: 16.0,
        childAspectRatio: 0.7,
      ),
      itemCount: _products.length,
      itemBuilder: (BuildContext context, int index) {
        final Product product = _products[index];

        return Card(
          elevation: 4.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Expanded(
                child: Image.network(
                  product.imageUrl,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return Center(
                      child: CircularProgressIndicator(
                        value: progress.expectedTotalBytes != null
                            ? progress.cumulativeBytesLoaded /
                                progress.expectedTotalBytes!
                            : null,
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                        child:
                            Icon(Icons.broken_image, size: 40, color: Colors.grey));
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      product.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Quality: ${product.quality}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.grey,
                      ),
                    ),
                    Text(
                      'Size: ${product.size}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.grey,
                      ),
                    ),
                    Text(
                      'Price: ${product.price}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class HomePage extends StatelessWidget {
  final AppNavigationData navigation;

  const HomePage({super.key, required this.navigation});

  static const List<Map<String, dynamic>> _drawerItems = [
    {'title': 'Clue', 'icon': Icons.lightbulb_outline, 'id': 'clue'},
    {'title': 'Customer', 'icon': Icons.people_outline, 'id': 'customer'},
    {'title': 'Contact', 'icon': Icons.contact_mail_outlined, 'id': 'contact'},
    {'title': 'Product Query', 'icon': Icons.search, 'id': 'product_query'},
    {'title': 'Settings', 'icon': Icons.settings_outlined, 'id': 'settings'},
    {'title': 'Business', 'icon': Icons.business_outlined, 'id': 'business'},
  ];

  Widget _buildBodyContent(String itemId) {
    switch (itemId) {
      case 'product_query':
        return const ElectronicsProductGrid();
      default:
        final String title = _drawerItems
            .firstWhere((item) => item['id'] == itemId, orElse: () => _drawerItems[0])['title']
            as String;
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Welcome to Polwax!\nYou have selected: $title',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, color: Colors.black87),
            ),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: navigation,
      builder: (context, selectedItemId, _) {
        return Scaffold(
          appBar: AppBar(
            title: Row(
              children: <Widget>[
                const Text('Polwax'),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search...',
                      hintStyle: const TextStyle(color: Colors.white70),
                      filled: true,
                      fillColor: Colors.black54,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      isDense: true,
                      prefixIcon: const Icon(Icons.search, color: Colors.white70),
                    ),
                    style: const TextStyle(color: Colors.white),
                    cursorColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          drawer: Drawer(
            child: ListView(
              padding: EdgeInsets.zero,
              children: <Widget>[
                const DrawerHeader(
                  decoration: BoxDecoration(color: Colors.blue),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: <Widget>[
                      Text(
                        'Polwax Navigation',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Explore your options',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
                ..._drawerItems.map<Widget>((item) {
                  final String itemId = item['id'] as String;
                  final bool isSelected = selectedItemId == itemId;
                  return ListTile(
                    leading: Icon(item['icon'] as IconData),
                    title: Text(item['title'] as String),
                    selected: isSelected,
                    selectedTileColor: Colors.blue.withOpacity(0.1),
                    onTap: () {
                      navigation.selectItem(itemId);
                      Navigator.pop(context);
                    },
                  );
                }).toList(),
              ],
            ),
          ),
          body: _buildBodyContent(selectedItemId),
        );
      },
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final navigation = AppNavigationData();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(navigation: navigation),
    );
  }
}

void main() {
  runApp(const MyApp());
}
