import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapHandlerWidget extends StatefulWidget {
  const MapHandlerWidget({
    super.key,
    this.latitude = 50.0,
    this.longitude = 0.0,
    this.zoom = 6.0,
  });

  final double latitude;
  final double longitude;
  final double zoom;

  @override
  State<MapHandlerWidget> createState() => _MapHandlerWidgetState();
}

class _MapHandlerWidgetState extends State<MapHandlerWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FlutterMap(
        options: MapOptions(
          initialCenter: LatLng(widget.latitude, widget.longitude),
          initialZoom: widget.zoom,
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
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pop(context);
        },
        child: Icon(Icons.close),
      ),
    );
  }
}
