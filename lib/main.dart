import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AdvancedFoodApp());
}

class AdvancedFoodApp extends StatelessWidget {
  const AdvancedFoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: MaterialApp(
        title: 'Foodie Mobile',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFE45B35)),
          scaffoldBackgroundColor: const Color(0xFFF8F7F4),
          cardTheme: const CardThemeData(elevation: 1, margin: EdgeInsets.zero),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
