import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:mehrshad/LoginResponseModel.dart';

import 'StoreMainMenuPage.dart';

class LoginWidget extends StatefulWidget {
  const LoginWidget({Key? key}) : super(key: key);

  @override
  State<LoginWidget> createState() => _LoginWidgetState();
}

class _LoginWidgetState extends State<LoginWidget> {
  var usernameController = TextEditingController();
  var passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("ورود",
          style: TextStyle(
              color: Colors.black45,
              fontFamily: "Vazir"
          ),
        ),
        centerTitle: true,
        leading: IconButton(icon: Icon(Icons.account_balance_wallet_outlined, color: Colors.black45,),
          onPressed: () {

          },),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: LoginUI(),

    );
  }
  Widget LoginUI(){
    return Builder(
      builder: (context) {
        return Stack(
          children: [
            Padding(padding: EdgeInsets.only(left: 20, top: 50,),
              child: Text("Sign In",
                style: TextStyle(
                  fontFamily: "Varela",
                  fontSize: 55,
                  color: Colors.grey[300],
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: EdgeInsets.only(left: 70, right: 70),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Material(
                      child: TextField(
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.fromLTRB(10, 20, 10, 20),
                          hintText: "نام کاربری",
                          hintStyle: TextStyle(
                            fontFamily: "Vazir",
                            fontSize: 15,
                            color: Colors.blueGrey[700],
                          ),
                          icon: Padding(
                            padding: EdgeInsets.only(left: 15,),
                            child: Icon(Icons.perm_identity,color: Colors.grey[500],),

                          ),
                        ),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: "Vazir",
                          fontSize: 20,
                        ),
                        controller: usernameController,
                      ),
                      elevation: 20,
                      borderRadius: BorderRadius.circular(40),
                      shadowColor: Colors.grey[200],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Material(
                      child: TextField(
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.fromLTRB(10, 20, 10, 20),
                          hintText: "رمز عبور",
                          hintStyle: TextStyle(
                            fontFamily: "Vazir",
                            fontSize: 15,
                            color: Colors.blueGrey[700],
                          ),
                          icon: Padding(
                            padding: EdgeInsets.only(left: 15,),
                            child: Icon(Icons.lock_outline,color: Colors.grey[500],),

                          ),
                        ),
                        obscureText: true,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: "Vazir",
                          fontSize: 20,
                        ),
                        controller: passwordController,
                      ),
                      elevation: 20,
                      borderRadius: BorderRadius.circular(40),
                      shadowColor: Colors.grey[200],
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 50, right: 50,),
                      child: Material(
                        elevation: 20,
                        borderRadius: BorderRadius.circular(40),
                        color: Colors.red[900],
                        child: InkWell(
                          onTap: (){
                            sendLoginRequest(username: usernameController.text, password: passwordController.text, context: context);
                          },
                          child: Container(
                            height: 60,
                            child: Center(
                              child: Text("ورود",
                                style: TextStyle(
                                  fontFamily: "Vazir",
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

              ),
            ),
          ],


        );
      }
    );
  }
  void sendLoginRequest({ required BuildContext context , required String username , required String password}) async {
    var url = "http://welearnacademy.ir/flutter/api/?type=login";
    var body = <String,dynamic>{};
    body["username"] = username;
    body["password"] = password;
    Response response = await post(Uri.parse(url), body: body);
    if(response.statusCode==200){
      //Successful
      var loginJson = json.decode(utf8.decode(response.bodyBytes));
      var model = LoginResponseModel(loginJson["result"], loginJson["message"]);
      if(model.result==0){
        showMySnackBar(context, model.message);
      }else if(model.result==1){
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            transitionDuration: Duration(milliseconds: 300,),
            pageBuilder: (BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) {
              return Store();
            },
            transitionsBuilder: (BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation, Widget child) {
              return ScaleTransition(
                scale: Tween<double>(begin: 0, end: 1,).animate(CurvedAnimation(parent: animation, curve: Curves.easeInOutQuad)),
                child: child,
              );
            },

          ),
        );

      }
    }else{
      //Error
      showMySnackBar(context, "درخواست با خطا مواجه شد💔");
    }
  }
  void showMySnackBar(BuildContext context , String message){
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(message,
              style: TextStyle(
                fontFamily: "Vazir",
                fontSize: 15,

              ),),
        ));
  }

}
