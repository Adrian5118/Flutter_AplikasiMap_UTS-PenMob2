import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:simple_flutter_map/map_handler.dart';

class MapListWidget extends StatefulWidget {
  const MapListWidget({super.key});

  @override
  State<MapListWidget> createState() => _MapListWidgetState();
}

class _MapListWidgetState extends State<MapListWidget> {
  final _formKey = GlobalKey<FormState>();
  final Map<String, TextEditingController> _controllers = {
    "Name": TextEditingController(),
    "Latitude": TextEditingController(),
    "Longitude": TextEditingController(),
  };

  LinkedHashMap<String, MapListItem> savedMaps = LinkedHashMap.from({
    "Map Kalimantan": MapListItem("Kalimantan", 0, 117),
  });

  void addNewEntry(String name, double latitude, double longitude) {
    setState(() {
      savedMaps.putIfAbsent(name, () => MapListItem(name, latitude, longitude));
    }); // Forces reload
  }

  void _dropEntry(String name) {
    setState(() {
      savedMaps.remove(name);
    }); // Forces reload
  }

  @override
  void dispose() {
    _controllers.forEach((_, item) => item.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Pinned Maps", style: TextStyle(fontSize: 20)),
              MaterialButton(
                onPressed: () async {
                  await showDialog<void>(
                    context: context,
                    builder: (context) => AlertDialog(
                      content: Column(
                        children: [
                          const Text("New Pin", style: TextStyle(fontSize: 20)),
                          Form(
                            key: _formKey,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 3,
                                    horizontal: 10,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text("Name"),
                                      SizedBox(
                                        width: 240,
                                        child: TextFormField(
                                          controller: _controllers["Name"],
                                          validator: (value) {
                                            if (value == null ||
                                                value.isEmpty) {
                                              return "Please enter your new map pin name!";
                                            }

                                            return null;
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 3,
                                    horizontal: 10,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text("Latitude"),
                                      SizedBox(
                                        width: 240,
                                        child: TextFormField(
                                          controller: _controllers["Latitude"],
                                          validator: (value) {
                                            if (value == null ||
                                                value.isEmpty) {
                                              return "Please enter your latitude here!";
                                            }

                                            try {
                                              double val = double.parse(value);

                                              if (val >= 90.0 || val <= -90.0) {
                                                return "The entered value is too big!";
                                              }

                                              return null;
                                            } catch (e) {
                                              return "Not a number!";
                                            }
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 3,
                                    horizontal: 10,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text("Longitude"),
                                      SizedBox(
                                        width: 240,
                                        child: TextFormField(
                                          controller: _controllers["Longitude"],
                                          validator: (value) {
                                            if (value == null ||
                                                value.isEmpty) {
                                              return "Please enter your longitude here!";
                                            }

                                            try {
                                              double val = double.parse(value);

                                              if (val >= 180.0 ||
                                                  val <= -180.0) {
                                                return "The entered value is too big!";
                                              }

                                              return null;
                                            } catch (e) {
                                              return "Not a number!";
                                            }
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 22,
                                    horizontal: 18,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      ElevatedButton(
                                        child: const Text("Cancel"),
                                        onPressed: () =>
                                            Navigator.of(context).pop(),
                                      ),
                                      ElevatedButton(
                                        child: const Text("Save"),
                                        onPressed: () {
                                          if (_formKey.currentState!
                                              .validate()) {
                                            _formKey.currentState!.save();
                                            addNewEntry(
                                              'Map ${_controllers["Name"]!.text}',
                                              double.parse(
                                                _controllers["Latitude"]!.text,
                                              ),
                                              double.parse(
                                                _controllers["Longitude"]!.text,
                                              ),
                                            );
                                            Navigator.of(context).pop();
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                child: Icon(Icons.add),
              ),
            ],
          ),
        ),
        ListView(
          scrollDirection: Axis.vertical,
          shrinkWrap: true,
          children: savedMaps.values.map((savedMap) {
            return ListTile(
              title: Text(savedMap.name),
              subtitle: Text(
                "Latitude: ${savedMap.latitude} | Longitude: ${savedMap.longitude}",
              ),
              trailing: MaterialButton(
                onPressed: () => _dropEntry(savedMap.name),
                child: Icon(Icons.delete),
              ),
              onTap: () =>
                  Navigator.pushNamed(context, "/map", arguments: savedMap),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class MapListItem {
  String name;
  double latitude;
  double longitude;

  MapListItem(this.name, this.latitude, this.longitude);
}
