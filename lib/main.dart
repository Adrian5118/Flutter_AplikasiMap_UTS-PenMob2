import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:simple_flutter_map/about.dart';
import 'package:simple_flutter_map/login.dart';
import 'package:simple_flutter_map/map_handler.dart';
import 'package:simple_flutter_map/map_list.dart';
import 'package:simple_flutter_map/register.dart';

void main() {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    MaterialApp matApp = MaterialApp(
      title: 'Simple Flutter Map',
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
      debugShowCheckedModeBanner: false,
      initialRoute: "/login",
      routes: {
        "/": (context) => HomepageWidget(),
        "/map": (context) => MapHandlerWidget(),
        "/about": (context) => AboutWidget(),
        "/login": (context) => LoginWidget(),
        "/register": (context) => RegisterWidget(),
      },
    );

    FlutterNativeSplash.remove();
    return matApp;
  }
}

class HomepageWidget extends StatelessWidget {
  const HomepageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Center(child: Text("Simple Flutter Map App"))),
      ),
      body: Center(child: MapListWidget()),
      drawer: Drawer(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Center(
                child: const Text("Navigation", style: TextStyle(fontSize: 24)),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(vertical: 5),
              child: MaterialButton(
                onPressed: () {
                  Navigator.pushNamed(context, "/");
                },
                child: const Text("Home"),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(vertical: 5),
              child: MaterialButton(
                onPressed: () {
                  Navigator.pushNamed(context, "/about");
                },
                child: const Text("About"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
