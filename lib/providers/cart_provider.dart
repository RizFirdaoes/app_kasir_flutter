import 'package:app_kasir/models/product_model.dart';
import 'package:material_ui/material_ui.dart';

class CartProvider with ChangeNotifier {
  // Private state: Daftar item di dalam keranjang kasir
  final List<ProductModel> _items = [];

  //Getter untuk membaca data dari luar
  List<ProductModel> get items => _items;

  //logika tambah produk ke keranjang
  void addToCart(ProductModel product) {
    _items.add(product);
    notifyListeners();
  }

  //logika hapus produk dari keranjang
  void removeFromCart(ProductModel product) {
    _items.remove(product);
    notifyListeners();
  }

  //Kalkulasi Total harga belanja kasir
  double get totalprice => _items.fold(0, (sum, item) => sum + item.price);
}
