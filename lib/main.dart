import 'dart:math';
import 'package:flutter/material.dart';
import 'package:simple_flutter_map/map_handler.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Scaffold(appBar: AppBar(), body: HomepageWidget()),
    );
  }
}

class HomepageWidget extends StatefulWidget {
  const HomepageWidget({super.key});

  @override
  State<HomepageWidget> createState() => _HomepageWidgetState();
}

class _HomepageWidgetState extends State<HomepageWidget> {
  @override
  List<String> savedNames = ["Kalimantan", "Jawa Barat"];
  List<List<double>> savedCoordinates = [
    [0, 114],
    [-7, 107],
  ];

  final _formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController latController = TextEditingController();
  TextEditingController lonController = TextEditingController();

  void addCoordinate(String name, List<double> coordinate) {
    if (coordinate.length != 2) throw Exception("");

    savedNames.add(name);
    savedCoordinates.add(coordinate);
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Simple Flutter Map App")),
      body: ListView.builder(
        padding: const EdgeInsets.all(4),
        itemCount: savedCoordinates.length,
        itemBuilder: (BuildContext context, int index) {
          return Container(
            margin: EdgeInsetsGeometry.symmetric(vertical: 4),
            child: ListTile(
              title: Text(savedNames[index]),
              subtitle: Text(
                "Latitude: ${savedCoordinates[index][0]}. Longitude: ${savedCoordinates[index][1]}",
              ),
              trailing: MaterialButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => MapHandlerWidget(
                        latitude: savedCoordinates[index][0],
                        longitude: savedCoordinates[index][1],
                      ),
                    ),
                  );
                },
                child: Icon(Icons.navigate_next),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          addCoordinate("${savedNames.length}", [
            Random().nextDouble() * 89,
            Random().nextDouble() * 179,
          ]);
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
