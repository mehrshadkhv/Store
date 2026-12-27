import 'package:material_ui/material_ui.dart';
import 'package:mehrshad/data/shopping_basket_data.dart';
import 'package:mehrshad/models/product.dart';

class DescriptionPage extends StatelessWidget {
  final Product _product;
  const DescriptionPage(this._product, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "فروشگاه",
          style: TextStyle(color: Colors.black45, fontFamily: "Vazir"),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black45,
          ),
          onPressed: () {},
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Builder(builder: (context) {
        return Column(
          children: [
            const SizedBox(
              height: 20,
            ),
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 10,
                ),
                child: Text(
                  "Shoes",
                  style: TextStyle(
                    fontFamily: "Varela",
                    color: Colors.red[700],
                    fontSize: 40,
                  ),
                ),
              ),
            ),
            const SizedBox(),
            Center(
              child: Image.network(
                _product.Imageurl,
                height: 280,
                width: 280,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.broken_image_outlined,
                    size: 64,
                    color: Colors.grey),
              ),
            ),
            Text(
              _product.price,
              style: TextStyle(
                color: Colors.red[700],
                fontSize: 30,
                fontFamily: "Vazir",
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Text(
              _product.productName,
              style: TextStyle(
                color: Colors.grey[700],
                fontSize: 20,
                fontFamily: "Vazir",
              ),
            ),
            const SizedBox(
              height: 40,
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: 45,
                right: 45,
              ),
              child: Text(
                _product.description,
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
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(
                    bottom: 20,
                  ),
                  child: GestureDetector(
                    onTap: () {
                      // ignore: avoid_print
                      print("Added To Basket ${_product.productName}");
                      ShoppingBasketData.getInstance()!
                          .basketItems
                          .add(_product);
                      // ignore: avoid_print
                      print(
                          ShoppingBasketData.getInstance()!.basketItems.length);
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text(
                          // ignore: unnecessary_string_interpolations, prefer_adjacent_string_concatenation
                          "${_product.productName}" +
                              "به سبد خرید شما اضافه شد",
                          style: const TextStyle(
                            fontFamily: "Vazir",
                            fontSize: 15,
                          ),
                        ),
                      ));
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.red[700],
                        borderRadius:
                            const BorderRadius.all(Radius.circular(10)),
                      ),
                      width: MediaQuery.of(context).size.width - 50,
                      height: 50,
                      child: const Center(
                        child: Text(
                          "افزودن به سبد خرید",
                          style: TextStyle(
                            fontFamily: "Vazir",
                            fontSize: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            )
          ],
        );
      }),
    );
  }
}
