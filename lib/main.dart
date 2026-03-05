import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator Volume',
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int bangun = 0;
  TextEditingController a = TextEditingController();
  TextEditingController b = TextEditingController();
  String hasil = '';

  void hitung() {
    double? x = double.tryParse(a.text);
    double? y = double.tryParse(b.text);

    if (x == null || (bangun != 0 && y == null)) {
      setState(() => hasil = "Input tidak valid");
      return;
    }

    double v = 0;

    if (bangun == 0) v = x * x * x;
    if (bangun == 1) v = pi * x * x * y!;
    if (bangun == 2) v = (1/3) * pi * x * x * y!;

    setState(() => hasil = "Volume = ${v.toStringAsFixed(2)} cm³");
  }

  Widget tab(String text, int i) {
    bool aktif = bangun == i;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            bangun = i;
            hasil = '';
            a.clear();
            b.clear();
          });
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12),
          margin: EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: aktif ? Colors.blue : Colors.grey[300],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                color: aktif ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget input(String label, TextEditingController c) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: c,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Kalkulator Volume")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            Row(
              children: [
                tab("Kubus", 0),
                tab("Tabung", 1),
                tab("Kerucut", 2),
              ],
            ),

            SizedBox(height: 20),

            input(bangun == 0 ? "Sisi" : "Jari-jari", a),

            if (bangun != 0)
              input("Tinggi", b),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: hitung,
              child: Text("Hitung"),
            ),

            SizedBox(height: 20),

            Text(
              hasil,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            )
          ],
        ),
      ),
    );
  }
}