import "package:flutter/material.dart";

class AboutWidget extends StatelessWidget {
  const AboutWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("About")),
      body: Center(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 6),
              child: const Text(
                "Creator Information",
                style: TextStyle(fontSize: 24),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(vertical: 3),
              color: Color.fromARGB(210, 255, 255, 255),
              child: Column(
                children: [
                  const Text("Nama: Adrianto"),
                  const Text("Kelas: TIF RP-23 CID B"),
                  const Text("NPM: 23552011381"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
