import 'package:flutter/material.dart';

void main() => runApp(const AnushkaApp());

class AnushkaApp extends StatelessWidget {
  const AnushkaApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Anushka Medical',
    theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF168A55)), useMaterial3: true),
    home: const ShopHome(),
  );
}

class Medicine {
  final String name, detail, category;
  final int price;
  final IconData icon;
  const Medicine(this.name, this.detail, this.category, this.price, this.icon);
}

const medicines = <Medicine>[
  Medicine('Paracetamol 500 mg', '10 tablets · Fever & pain relief', 'Common medicines', 20, Icons.medication),
  Medicine('Vitamin C Tablets', '10 tablets · Supplement', 'Vitamins', 65, Icons.health_and_safety),
  Medicine('Digital Thermometer', 'Easy-to-read display', 'Health devices', 120, Icons.thermostat),
  Medicine('ORS Sachet', 'Electrolyte replacement', 'Wellness', 22, Icons.water_drop),
  Medicine('Bandage Roll', 'First-aid essential', 'First aid', 35, Icons.healing),
  Medicine('Hand Sanitizer', '100 ml · Hygiene', 'Personal care', 55, Icons.sanitizer),
];

class ShopHome extends StatefulWidget {
  const ShopHome({super.key});
  @override
  State<ShopHome> createState() => _ShopHomeState();
}

class _ShopHomeState extends State<ShopHome> {
  final Map<Medicine, int> cart = {};
  String search = '';
  int tab = 0;
  int get count => cart.values.fold(0, (a, b) => a + b);
  int get total => cart.entries.fold(0, (a, e) => a + e.key.price * e.value);

  @override
  Widget build(BuildContext context) {
    final filtered = medicines.where((m) => m.name.toLowerCase().contains(search.toLowerCase())).toList();
    return Scaffold(
      appBar: AppBar(
        title: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('अनुष्का मेडिकल', style: TextStyle(fontWeight: FontWeight.bold)),
          Text('अँड जनरल स्टोअर्स', style: TextStyle(fontSize: 12)),
        ]),
        actions: [IconButton(onPressed: () => setState(() => tab = 2), icon: Badge(label: Text('$count'), child: const Icon(Icons.shopping_cart_outlined)))],
      ),
      body: tab == 2 ? cartPage() : tab == 1 ? ordersPage() : homePage(filtered),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.storefront_outlined), selectedIcon: Icon(Icons.storefront), label: 'Shop'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'Orders'),
          NavigationDestination(icon: Icon(Icons.shopping_cart_outlined), label: 'Cart'),
        ],
      ),
    );
  }

  Widget homePage(List<Medicine> items) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(color: const Color(0xFFE5F5EC), borderRadius: BorderRadius.circular(18)),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Your health, our priority', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: Color(0xFF116B43))),
          SizedBox(height: 6),
          Text('Order health essentials from your local medical store.'),
        ]),
      ),
      const SizedBox(height: 16),
      TextField(
        decoration: InputDecoration(hintText: 'Search medicines and products', prefixIcon: const Icon(Icons.search), border: OutlineInputBorder(borderRadius: BorderRadius.circular(14))),
        onChanged: (v) => setState(() => search = v),
      ),
      const SizedBox(height: 18),
      const Text('Shop by category', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      Wrap(spacing: 8, runSpacing: 8, children: ['All', 'Common medicines', 'Vitamins', 'Health devices', 'First aid'].map((c) => Chip(label: Text(c), backgroundColor: const Color(0xFFEAF6EF))).toList()),
      const SizedBox(height: 16),
      const Text('Popular products', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      ...items.map(productCard),
      const SizedBox(height: 12),
      OutlinedButton.icon(onPressed: () => showPrescriptionInfo(), icon: const Icon(Icons.upload_file), label: const Text('Upload prescription')),
    ],
  );

  Widget productCard(Medicine m) => Card(
    margin: const EdgeInsets.only(bottom: 10),
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Row(children: [
        CircleAvatar(radius: 25, backgroundColor: const Color(0xFFE5F5EC), child: Icon(m.icon, color: const Color(0xFF168A55))),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(m.name, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(m.detail, style: const TextStyle(fontSize: 12, color: Colors.black54)),
          const SizedBox(height: 4),
          Text('₹${m.price}', style: const TextStyle(fontWeight: FontWeight.bold)),
        ])),
        FilledButton(onPressed: () => setState(() => cart[m] = (cart[m] ?? 0) + 1), child: Text(cart[m] == null ? 'ADD' : '+ ${cart[m]}')),
      ]),
    ),
  );

  Widget cartPage() => ListView(padding: const EdgeInsets.all(16), children: [
    const Text('Your Cart', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
    if (cart.isEmpty) const Padding(padding: EdgeInsets.all(30), child: Center(child: Text('Your cart is empty. Add products to continue.'))),
    ...cart.entries.map((e) => ListTile(
      title: Text(e.key.name), subtitle: Text('₹${e.key.price} each'),
      leading: const Icon(Icons.medication),
      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
        IconButton(onPressed: () => setState(() { if (e.value <= 1) { cart.remove(e.key); } else { cart[e.key] = e.value - 1; } }), icon: const Icon(Icons.remove_circle_outline)),
        Text('${e.value}'),
        IconButton(onPressed: () => setState(() => cart[e.key] = e.value + 1), icon: const Icon(Icons.add_circle_outline)),
      ]),
    )),
    if (cart.isNotEmpty) ...[
      const Divider(),
      ListTile(title: const Text('Subtotal'), trailing: Text('₹$total', style: const TextStyle(fontWeight: FontWeight.bold))),
      FilledButton(onPressed: checkout, child: const Text('Proceed to checkout')),
    ],
  ]);

  Widget ordersPage() => const Center(child: Padding(padding: EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [
    Icon(Icons.receipt_long, size: 54, color: Colors.grey),
    SizedBox(height: 12),
    Text('Your orders will appear here', style: TextStyle(fontWeight: FontWeight.bold)),
    Text('Place your first order to get started.'),
  ])));

  void showPrescriptionInfo() => showDialog(context: context, builder: (_) => AlertDialog(
    title: const Text('Prescription required?'),
    content: const Text('For prescription medicines, please share a valid doctor prescription with the store. This demo app does not upload files yet.'),
    actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
  ));

  void checkout() => showDialog(context: context, builder: (ctx) => AlertDialog(
    title: const Text('Delivery details'),
    content: const Text('Checkout screen is a starter placeholder. Connect your store address, delivery area, payment gateway and order backend before accepting real orders.'),
    actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close'))],
  ));
}
