import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart';
import 'package:mehrshad/models/branch.dart';

class BranchesPage extends StatefulWidget {
  const BranchesPage({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _BranchesPageState createState() => _BranchesPageState();
}

class _BranchesPageState extends State<BranchesPage> {
  final Set<Marker> _branchesList = {};
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();
  void onComplete(GoogleMapController controller) {
    if (!_controller.isCompleted) {
      _controller.complete(controller);
    }
  }

  @override
  void initState() {
    super.initState();
    fetchPoints();
  }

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
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: GoogleMap(
        onMapCreated: onComplete,
        markers: _branchesList,
        initialCameraPosition: const CameraPosition(
          target: LatLng(35.782258, 51.352823),
          zoom: 5,
        ),
      ),
    );
  }

  void fetchPoints() async {
    var url = "https://welearn.ir/flutter/branches.json";
    Response response = await get(Uri.parse(url));
    // ignore: avoid_print
    print(utf8.decode(response.bodyBytes));
    if (!mounted) return;
    setState(() {
      var pointsjson = json.decode(utf8.decode(response.bodyBytes));
      for (var point in pointsjson) {
        var b = Branch(point["shop_name"], point["id"], point["tel"],
            point["lat"], point["lng"], point["manager"]);
        Marker marker = Marker(
          markerId: MarkerId(b.id.toString()),
          position: LatLng(b.lat, b.lng),
          infoWindow: InfoWindow(
            title: b.name,
            snippet: b.manager,
          ),
        );
        _branchesList.add(marker);
      }
    });
  }
}
