import 'package:flutter/material.dart';
import 'package:mehrshad/ShoppingBasketData.dart';
import 'Product.dart';
// ignore: must_be_immutable
class Descriptionpage extends StatelessWidget {

  Product _product;
  Descriptionpage(this._product);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("فروشگاه",
          style: TextStyle(
              color: Colors.black45,
              fontFamily: "Vazir"
          ),
        ),
        centerTitle: true,
        leading: IconButton(icon: Icon(Icons.arrow_back , color: Colors.black45,),
          onPressed: () {  },),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Builder(
        builder: (context) {
          return Column(
            children: [
              SizedBox(
                height: 20,
              ),
              Align(
                child: Padding(
                  padding: const EdgeInsets.only(left: 10,),
                  child: Text("Shoes",
                    style: TextStyle(
                      fontFamily: "Varela",
                      color: Colors.red[700],
                      fontSize: 40,


                    ),
                  ),
                ),
                alignment: Alignment.topLeft,
              ),
              SizedBox(

              ),
              Center(
                child: Image.network(_product.Imageurl,
                  height: 280,
                  width: 280,
                  fit: BoxFit.contain,
                ),
              ),
              Text(_product.Price,
                style: TextStyle(
                  color: Colors.red[700],
                  fontSize: 30,
                  fontFamily: "Vazir",

                ),
              ),
              SizedBox(
                height: 20,
              ),
              Text(_product.ProductName,
                style: TextStyle(
                  color: Colors.grey[700],
                  fontSize: 20,
                  fontFamily: "Vazir",
                ),
              ),
              SizedBox(
                height: 40,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 45, right: 45,),
                child: Text(_product.Description,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                    fontFamily: "Vazir",
                  ),
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.center,
                ),
              ),
              Expanded(
                child: Align(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 20,),
                    child: GestureDetector(
                      onTap: (){
                        print("Added To Basket ${_product.ProductName}");
                        ShoppingBasketData.getInstance()!.basketItems.add(_product);
                        print(ShoppingBasketData.getInstance()!.basketItems.length);
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text("${_product.ProductName}"+"به سبد خرید شما اضافه شد",
                              style: TextStyle(
                                fontFamily: "Vazir",
                                fontSize: 15,
                              ),
                            ),
                        ));
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.red[700],
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                        child: Center(
                          child: Text("افزودن به سبد خرید",
                            style: TextStyle(
                              fontFamily: "Vazir",
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        width: MediaQuery.of(context).size.width-50,
                        height: 50,
                      ),
                    ),
                  ),
                  alignment: Alignment.bottomCenter,
                ),
              )
            ],
          );
        }
      ),
    );
  }
}
