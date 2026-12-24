import 'package:app_kasir/components/components.dart';
import 'package:app_kasir/models/product_model.dart';
import 'package:app_kasir/pages/checkout.dart';
import 'package:app_kasir/pages/product.dart';
import 'package:app_kasir/providers/cart_provider.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:app_kasir/colors.dart';
import 'package:provider/provider.dart';

class CashierPage extends StatefulWidget {
  const new({super.key});

  @override
  State<CashierPage> createState() => _CashierPageState();
}

class _CashierPageState extends State<CashierPage> {
  final searchController = TextEditingController();

  final List<ProductModel> products = [
    ProductModel(
      id: 'PRD-001',
      image: 'https://ui-avatars.com/api/?name=Pensilr&background=random',
      name: 'Pensil',
      price: 20000,
      unit: 'Pack',
    ),
    ProductModel(
      id: 'PRD-002',
      image: 'https://ui-avatars.com/api/?name=Pulpen&background=random',
      name: 'Pulpen',
      price: 25000,
      unit: 'Pack',
    ),
    ProductModel(
      id: 'PRD-003',
      image: 'https://ui-avatars.com/api/?name=Penghapus&background=random',
      name: 'Penghapus',
      price: 15000,
      unit: 'Pack',
    ),
    ProductModel(
      id: 'PRD-004',
      image: 'https://ui-avatars.com/api/?name=Penggaris&background=random',
      name: 'Penggaris',
      price: 5000,
      unit: 'Pcs',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text('Kasir'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ProductPage()),
                );
              },
              icon: Icon(LucideIcons.package),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: RegularFormInput(
              controller: searchController,
              hintText: 'Search by product name or SKU',
              icon: Icon(LucideIcons.search, size: 22),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 100),
              itemCount: products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 3 / 4,
              ),
              itemBuilder: (context, index) {
                return CardProduct(data: products[index]);
              },
            ),
          ),
        ],
      ),
      floatingActionButton: cart.items.isEmpty
          ? null
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CheckoutPage()),
                    );
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 24),
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      spacing: 16,
                      children: [
                        Icon(LucideIcons.shoppingCart, color: AppColors.white),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RegularText.semiBold(
                                '${cart.items.length} Item',
                                color: AppColors.white,
                              ),
                              RegularText.semiBold(
                                NumberFormat.currency(
                                  locale: 'id',
                                  symbol: 'Rp ',
                                ).format(cart.totalprice),
                                color: AppColors.white,
                              ),
                            ],
                          ),
                        ),
                        Icon(LucideIcons.chevronRight, color: AppColors.white),
                      ],
                    ),
                  ),
                ),
              ],
            ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
