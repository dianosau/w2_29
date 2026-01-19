import 'package:flutter/material.dart';

class Kinetic extends StatefulWidget {
  const Kinetic({super.key});

  @override
  State<Kinetic> createState() => KineticState();
}

class KineticState extends State<Kinetic> {
  int _mass = 0;
  int _vector = 0;
  double _kinetic = 0;

  TextEditingController _massCtrl = TextEditingController();
  TextEditingController _vectorCtrl = TextEditingController();

  void _calkin() {
    _mass = int.tryParse(_massCtrl.text) ?? 0;
    _vector = int.tryParse(_vectorCtrl.text) ?? 0;

    setState(() {
      _kinetic = (_mass * (_vector * _vector) / 2);
    });
  }

  final InputDecoration _textFieldStyle = InputDecoration(
    border: OutlineInputBorder(),
    filled: true,
    fillColor: Colors.white,
    contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("พลังงานจลน์"),
        centerTitle: true,
        backgroundColor: Colors.pink[200],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.pink[200]!, Colors.blue[100]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              // แสดงค่ามวลและเวกเตอร์
              Container(
                padding: EdgeInsets.all(10),
                width: double.infinity,
                child: Column(
                  children: [
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("มวล", style: TextStyle(fontSize: 22)),
                        Text("$_mass กก.", style: TextStyle(fontSize: 22)),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("เวกเตอร์", style: TextStyle(fontSize: 22)),
                        Text("$_vector ม./วินาที", style: TextStyle(fontSize: 22)),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("พลังงานจลน์ คือ", style: TextStyle(fontSize: 22)),
                        Text("$_kinetic จูล", style: TextStyle(fontSize: 22)),
                      ],
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              ),

              // TextField สำหรับมวล
              TextField(
                controller: _massCtrl,
                keyboardType: TextInputType.number,
                decoration: _textFieldStyle.copyWith(
                  label: Text("มวล"),
                  hint: Text("กรอกมวล"),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              SizedBox(height: 10),

              // TextField สำหรับเวกเตอร์
              TextField(
                controller: _vectorCtrl,
                keyboardType: TextInputType.number,
                decoration: _textFieldStyle.copyWith(
                  label: Text("เวกเตอร์"),
                  hint: Text("กรอกเวกเตอร์"),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              SizedBox(height: 10),

              // ใช้ Align เพื่อให้ปุ่มอยู่กลางในแนวนอน
              Align(
                alignment: Alignment.center, // จัดปุ่มให้กลางในแนวนอน
                child: ElevatedButton(
                  onPressed: _calkin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink[400], // กำหนดสีพื้นหลังของปุ่ม
                    padding: EdgeInsets.symmetric(vertical: 15, horizontal: 40),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text("คำนวณ", style: TextStyle(fontSize: 20, color: Colors.white)),
                )

              ),
            ],
          ),
        ),
      ),
    );
  }
}
