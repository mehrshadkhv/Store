
import 'Product.dart';

class ShoppingBasketData {
  static ShoppingBasketData?  _instance;
  late List<Product> _basketItems;

  List<Product> get basketItems => _basketItems;

  set basketItems(List<Product> value) {
    _basketItems = value;
  }
  ShoppingBasketData() {
    _basketItems = <Product>[];
  }

  static ShoppingBasketData? getInstance() {
    if(_instance == null){
      _instance = ShoppingBasketData();
    }
   return _instance;
  }
}