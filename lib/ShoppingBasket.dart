import 'package:flutter/material.dart';
import 'package:mehrshad/ShoppingBasketData.dart';
import 'package:mehrshad/ShoppingBasketItem.dart';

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
        title: Text("سبد خرید",
          style: TextStyle(
              color: Colors.black45,
              fontFamily: "Vazir"
          ),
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
          padding: EdgeInsets.only(bottom: 85),
          child: ListView.builder(
            itemCount: ShoppingBasketData.getInstance()!.basketItems.length,
            itemBuilder: (context, postion) {
              return GestureDetector(
                child: Padding(
                    padding: const EdgeInsets.only(left: 10, right: 10, top: 10),
                    child: ShoppingBasketItem(
                      ShoppingBasketData.getInstance()!.basketItems[postion],
                      removeItem, postion,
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
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: 85,
                child: Center(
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
  void removeItem(int index){
    setState((){
      ShoppingBasketData.getInstance()!.basketItems.removeAt(index);
    });
  }
}
