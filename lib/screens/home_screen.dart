import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/menu_data.dart';
import '../providers/cart_provider.dart';
import '../services/device_service.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _category = 'All';
  String _search = '';
  final _searchController = TextEditingController();

  @override
  void dispose() { _searchController.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final categories = ['All', 'Meals', 'Sides', 'Desserts', 'Drinks'];
    final filtered = menuItems.where((food) =>
      (_category == 'All' || food.category == _category) &&
      (food.name.toLowerCase().contains(_search.toLowerCase()) ||
       food.description.toLowerCase().contains(_search.toLowerCase()))).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Foodie Mobile', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(tooltip: 'Notification demo', icon: const Icon(Icons.notifications_active_outlined),
            onPressed: () async {
              try {
                await DeviceService.showDemoNotification();
                if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Demo notification requested.')));
              } catch (e) { _showError(context, e.toString()); }
            }),
          Consumer<CartProvider>(builder: (_, cart, __) => Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Badge(label: Text('${cart.itemCount}'), child: IconButton(
              icon: const Icon(Icons.shopping_bag_outlined),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen())),
            )),
          )),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFFFFE4D6), Color(0xFFFFF3D7)]),
              borderRadius: BorderRadius.circular(22)),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Good food, good mood!', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
              SizedBox(height: 6),
              Text('Choose your favorites and add them to your cart.'),
            ]),
          ),
          const SizedBox(height: 16),
          TextField(controller: _searchController,
            decoration: InputDecoration(prefixIcon: const Icon(Icons.search),
              hintText: 'Search menu', filled: true, border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none)),
            onChanged: (value) => setState(() => _search = value)),
          const SizedBox(height: 14),
          SizedBox(height: 42, child: ListView(scrollDirection: Axis.horizontal,
            children: categories.map((c) => Padding(padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(label: Text(c), selected: _category == c,
                onSelected: (_) => setState(() => _category = c)))).toList())),
          const SizedBox(height: 16),
          if (filtered.isEmpty) const Padding(padding: EdgeInsets.all(24),
            child: Center(child: Text('No matching items. Try another search.'))),
          ...filtered.map((food) => Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(padding: const EdgeInsets.all(14), child: Row(children: [
              Container(width: 66, height: 66, alignment: Alignment.center,
                decoration: BoxDecoration(color: const Color(0xFFFFF0E8), borderRadius: BorderRadius.circular(16)),
                child: Text(food.emoji, style: const TextStyle(fontSize: 34))),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(food.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text(food.description, style: const TextStyle(color: Colors.black54, fontSize: 12)),
                const SizedBox(height: 6),
                Text('₹${food.price.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold)),
              ])),
              FilledButton.tonal(onPressed: () => context.read<CartProvider>().add(food),
                child: const Icon(Icons.add)),
            ])),
          )),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            icon: const Icon(Icons.location_on_outlined),
            label: const Text('Get current location'),
            onPressed: () async {
              try {
                final position = await DeviceService.getCurrentLocation();
                if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Lat ${position.latitude.toStringAsFixed(4)}, Lon ${position.longitude.toStringAsFixed(4)}')));
              } catch (e) { _showError(context, e.toString()); }
            }),
          OutlinedButton.icon(
            icon: const Icon(Icons.camera_alt_outlined),
            label: const Text('Try camera / gallery image picker'),
            onPressed: () async {
              final source = await showModalBottomSheet<bool>(context: context, builder: (_) => SafeArea(
                child: Wrap(children: [
                  ListTile(leading: const Icon(Icons.camera_alt), title: const Text('Take photo'), onTap: () => Navigator.pop(context, true)),
                  ListTile(leading: const Icon(Icons.photo_library), title: const Text('Choose from gallery'), onTap: () => Navigator.pop(context, false)),
                ])));
              if (source == null) return;
              try {
                final image = await DeviceService.pickImage(camera: source);
                if (image != null && context.mounted) ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Selected image: ${image.name}')));
              } catch (e) { _showError(context, e.toString()); }
            }),
        ],
      ),
    );
  }

  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
}
