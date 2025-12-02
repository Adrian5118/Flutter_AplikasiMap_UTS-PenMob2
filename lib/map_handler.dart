import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:simple_flutter_map/map_list.dart';

class MapHandlerWidget extends StatelessWidget {
  const MapHandlerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final savedMap = ModalRoute.of(context)!.settings.arguments as MapListItem;
    final MapController mapController = MapController();

    return Scaffold(
      appBar: AppBar(title: Center(child: Text(savedMap.name))),
      body: FlutterMap(
        mapController: mapController,
        options: MapOptions(
          initialCenter: LatLng(savedMap.latitude, savedMap.longitude),
          initialZoom: 7.3,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.app',
          ),
          RichAttributionWidget(
            attributions: [TextSourceAttribution('OpenStreetMap contributors')],
          ),
        ],
      ),
      drawer: Drawer(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          mainAxisSize: MainAxisSize.max,
          children: [
            Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: const Text(
                    "Information",
                    style: TextStyle(fontSize: 24),
                  ),
                ),
                Text(
                  "Latitude: ${savedMap.latitude.abs()}° ${savedMap.latitude >= 0 ? 'N' : 'S'}",
                ),
                Text(
                  "Longitude: ${savedMap.longitude.abs()}° ${savedMap.longitude >= 0 ? 'E' : 'W'}",
                ),
              ],
            ),
            ElevatedButton(
              onPressed: () => {
                Navigator.popUntil(context, ModalRoute.withName("/")),
              },
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: const Text("Back to Pin List"),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          mapController.move(
            LatLng(savedMap.latitude, savedMap.longitude),
            7.3,
          );
        },
        child: Icon(Icons.room),
      ),
    );
  }
}
