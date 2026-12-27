import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:mehrshad/pages/login_page.dart';
import 'package:mehrshad/widgets/shop_bottom_navigator.dart';
import 'package:http/http.dart';
import 'package:mehrshad/models/product.dart';
import 'package:mehrshad/pages/description_page.dart';
import 'package:mehrshad/pages/branches_page.dart';
import 'package:mehrshad/main.dart';

class Store extends StatefulWidget {
  const Store({Key? key}) : super(key: key);

  @override
  State<Store> createState() => _StoreState();
}

class _StoreState extends State<Store> {
  final List<Product> _items = [];
  @override
  void dispose() {
    darkNotifier.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    fetchItems();
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = darkNotifier.value;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "فروشگاه",
          style: const TextStyle(color: Colors.black45, fontFamily: "Vazir"),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.account_balance_wallet_outlined,
            color: Colors.black45,
          ),
          onPressed: () {
            Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const LoginWidget()));
          },
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => const BranchesPage()));
              },
              icon: const Icon(
                Icons.map,
                color: Colors.black45,
              ))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 15,
          children: List.generate(_items.length, (int position) {
            return generateItem(_items[position], context);
          }),
        ),
      ),
      bottomNavigationBar: const ShopBottomNavigator(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          isDark = !isDark;
          darkNotifier.value = isDark;
        },
        tooltip: 'Increment',
        child: Icon(
          isDark ? Icons.wb_sunny_outlined : Icons.bubble_chart,
          size: 50,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  void fetchItems() async {
    var url = "https://welearn.ir/flutter/products_list.json";
    Response response = await get(Uri.parse(url));
    // ignore: avoid_print
    print(utf8.decode(response.bodyBytes));
    setState(() {
      var productJson = json.decode(utf8.decode(response.bodyBytes));
      for (var i in productJson) {
        var productItem = Product(i["product_name"], i["id"], i["price"],
            i["image_url"], i["off"], i["description"]);
        _items.add(productItem);
      }
    });
  }
}

Card generateItem(Product product, context) {
  return Card(
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(30)),
    ),
    elevation: 4,
    child: InkWell(
      onTap: () {
        Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => DescriptionPage(product)));
      },
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 130,
              height: 130,
              child: Image.network(
                product.Imageurl,
                errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.broken_image_outlined,
                    size: 48,
                    color: Colors.grey),
              ),
            ),
            Text(
              product.price,
              style: TextStyle(
                fontFamily: "Vazir",
                color: Colors.red[700],
                fontSize: 16.0,
              ),
            ),
            Text(
              product.productName,
              style: const TextStyle(
                fontFamily: "Vazir",
                color: Color(0xFF575E67),
                fontSize: 16.0,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
