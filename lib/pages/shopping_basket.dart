import 'package:material_ui/material_ui.dart';
import 'package:mehrshad/data/shopping_basket_data.dart';
import 'package:mehrshad/widgets/shopping_basket_item.dart';

class ShoppingBasket extends StatefulWidget {
  const ShoppingBasket({Key? key}) : super(key: key);

  @override
  State<ShoppingBasket> createState() => _ShoppingBasketState();
}

class _ShoppingBasketState extends State<ShoppingBasket> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "سبد خرید",
          style: const TextStyle(color: Colors.black45, fontFamily: "Vazir"),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: basketUI(),
    );
  }

  Widget basketUI() {
    return Stack(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(bottom: 85),
          child: ListView.builder(
            itemCount: ShoppingBasketData.getInstance()!.basketItems.length,
            itemBuilder: (context, position) {
              return GestureDetector(
                child: Padding(
                  padding: const EdgeInsets.only(left: 10, right: 10, top: 10),
                  child: ShoppingBasketItem(
                    ShoppingBasketData.getInstance()!.basketItems[position],
                    removeItem,
                    position,
                  ),
                ),
              );
            },
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Material(
            color: Colors.red,
            child: InkWell(
              onTap: () {},
              child: SizedBox(
                width: MediaQuery.of(context).size.width,
                height: 85,
                child: const Center(
                  child: Text(
                    "پرداخت",
                    style: TextStyle(
                        fontFamily: "Vazir", fontSize: 20, color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
        )
      ],
    );
  }

  void removeItem(int index) {
    setState(() {
      ShoppingBasketData.getInstance()!.basketItems.removeAt(index);
    });
  }
}
