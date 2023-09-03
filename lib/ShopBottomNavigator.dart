import 'package:flutter/material.dart';
import 'package:mehrshad/LoginPage.dart';
import 'package:mehrshad/ShoppingBasket.dart';
import 'package:mehrshad/StoreMainMenuPage.dart';

class ShopBottomNavigator extends StatelessWidget {
  const ShopBottomNavigator({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      child: Container(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: 50,
              width: MediaQuery.of(context).size.width/2-30,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(onPressed: (){
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => Store()));
                  },
                    icon: Icon(Icons.home_outlined , color: Colors.blueGrey[600],size: 35,),
                  ),
                  IconButton(onPressed: (){
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => LoginWidget()));
                  },
                      icon: Icon(Icons.person_outline , color: Colors.blueGrey[600],size: 35,),
                  )
                ],
              ),

            ),
            Container(
              height: 50,
              width: MediaQuery.of(context).size.width/2-30,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(onPressed: (){
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => LoginWidget()));
                  },
                    icon: Icon(Icons.search, color: Colors.blueGrey[600],size: 35,),
                  ),
                  IconButton(onPressed: (){
                    Navigator.of(context).push(
                      PageRouteBuilder(
                        transitionDuration: Duration(milliseconds: 300,),
                        pageBuilder: (BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) {
                          return ShoppingBasket();
                        },
                        transitionsBuilder: (BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation, Widget child) {
                          return SlideTransition(
                              position: Tween<Offset>(begin: Offset(1,0), end: Offset(0,0)).animate(CurvedAnimation(parent: animation, curve: Curves.easeInOutQuad)),
                            child: child,
                          );
                        },

                      ),
                        );
                  },
                      icon: Icon(Icons.shopping_bag_outlined , color: Colors.blueGrey[600], size: 35,),
                  )

                ],
              ),
            ),
          ],
        ),
      ),
      color: Colors.white,
      shape: CircularNotchedRectangle(),
      notchMargin: 10.0,
      clipBehavior: Clip.antiAlias,

    );
  }
}
