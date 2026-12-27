import 'package:mehrshad/models/product.dart';

class ShoppingBasketData {
  static ShoppingBasketData? _instance;
  late List<Product> _basketItems;

  // ignore: unnecessary_getters_setters
  List<Product> get basketItems => _basketItems;

  set basketItems(List<Product> value) {
    _basketItems = value;
  }

  ShoppingBasketData() {
    _basketItems = <Product>[];
  }

  static ShoppingBasketData? getInstance() {
    _instance ??= ShoppingBasketData();
    return _instance;
  }
}
