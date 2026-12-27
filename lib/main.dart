import 'package:material_ui/material_ui.dart';
import 'package:mehrshad/pages/store_mainmenu_page.dart';

void main() => runApp(const MainMaterial());

final darkNotifier = ValueNotifier<bool>(false);

class MainMaterial extends StatelessWidget {
  const MainMaterial({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: darkNotifier,
      builder: (BuildContext context, bool isDark, Widget? child) {
        return MaterialApp(
          themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
          theme: ThemeData(primaryColor: Colors.blue),
          darkTheme: ThemeData.dark(),
          debugShowCheckedModeBanner: false,
          home: const Store(),
        );
      },
    );
  }
}
