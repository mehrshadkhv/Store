import 'package:material_ui/material_ui.dart';
import 'package:mehrshad/models/product.dart';

typedef OnRemovePressed = Function(int index);

// ignore: must_be_immutable
class ShoppingBasketItem extends StatefulWidget {
  late final Product _product;
  int _count = 0;
  final int _index;
  final OnRemovePressed _onRemovePressed;

  ShoppingBasketItem(this._product, this._onRemovePressed, this._index,
      {Key? key})
      : super(key: key);

  @override
  State<ShoppingBasketItem> createState() => _ShoppingBasketItemState();
}

class _ShoppingBasketItemState extends State<ShoppingBasketItem> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      child: SizedBox(
        height: 200,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          textDirection: TextDirection.rtl,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 40, left: 20),
              child: Image.network(
                widget._product.Imageurl,
                height: 100,
                width: 100,
                errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.broken_image_outlined,
                    size: 48,
                    color: Colors.grey),
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    top: 30,
                    right: 30,
                  ),
                  child: Text(
                    widget._product.productName,
                    style: const TextStyle(
                      fontFamily: "Vazir",
                      fontSize: 20,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    bottom: 30,
                  ),
                  child: Row(
                    textDirection: TextDirection.rtl,
                    children: [
                      GestureDetector(
                        child: const Icon(
                          Icons.chevron_right,
                          size: 35,
                        ),
                        onTap: () {
                          decrement();
                        },
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Text(widget._count.toString()),
                      const SizedBox(
                        width: 5,
                      ),
                      GestureDetector(
                        child: const Icon(
                          Icons.chevron_left,
                          size: 35,
                        ),
                        onTap: () {
                          increment();
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(
                    top: 15,
                    bottom: 20,
                    left: 20,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        child: const Icon(Icons.delete_outline),
                        onTap: () {
                          widget._onRemovePressed(widget._index);
                        },
                      ),
                      Text(
                        widget._product.price,
                        style: const TextStyle(
                          fontFamily: "Vazir",
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void increment() {
    setState(() {
      widget._count++;
    });
  }

  void decrement() {
    setState(() {
      if (widget._count == 0) {
        return;
      } else {
        widget._count--;
      }
    });
  }
}
