import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shopping Cart',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
        useMaterial3: true,
      ),
      home: const ShoppingCartScreen(),
    );
  }
}

class ShoppingCartScreen extends StatelessWidget {
  const ShoppingCartScreen({super.key});

  static const Color pink = Color(0xFFE79BF0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: const Icon(Icons.arrow_back, color: pink),
        title: const Text(
          'Shopping Cart',
          style: TextStyle(color: pink, fontSize: 18),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.shopping_cart, color: pink),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 8),
            const CartItem(boxColor: Color(0xFFE79BF0), price: '₱1,200'),
            const CartItem(boxColor: Color(0xFFA5F59A), price: '₱1,200'),
            const CartItem(boxColor: Color(0xFF1E90FF), price: '₱1,200'),
            const Spacer(),
            const Divider(color: Colors.black),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Text(
                    'Total = 1000000',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    color: pink,
                    child: const Column(
                      children: [
                        Text(
                          'Check Out',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text('3 Items', style: TextStyle(fontSize: 12)),
                      ],
                    ),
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

class CartItem extends StatelessWidget {
  const CartItem({super.key, required this.boxColor, required this.price});

  final Color boxColor;
  final String price;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(
            width: 70,
            height: 70,
            color: boxColor,
            child: const Icon(Icons.local_florist, color: Colors.white),
          ),
          const SizedBox(width: 16),
          Text(price, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
