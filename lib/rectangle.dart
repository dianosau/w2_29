import 'package:flutter/material.dart';

class Rectangle extends StatefulWidget {
  const Rectangle({super.key});

  @override
  State<Rectangle> createState() => RectangleState();
}

class RectangleState extends State<Rectangle> {
  int _width = 0;
  int _length = 0;
  int _area = 0;

  TextEditingController _widthCtrl = TextEditingController();
  TextEditingController _lengthCtrl = TextEditingController();

  void _calReg() {
    _width = int.tryParse(_widthCtrl.text) ?? 0;
    _length = int.tryParse(_lengthCtrl.text) ?? 0;

    setState(() {
      _area = _width * _length;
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
        title: Text("คำนวณพื้นที่สี่เหลี่ยม"),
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
              // กล่องแสดงผล
              Container(
                padding: EdgeInsets.all(10),
                width: double.infinity,
                child: Column(
                  children: [
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("ความกว้าง", style: TextStyle(fontSize: 22)),
                        Text("$_width ม.", style: TextStyle(fontSize: 22)),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("ความยาว", style: TextStyle(fontSize: 22)),
                        Text("$_length ม.", style: TextStyle(fontSize: 22)),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("พื้นที่คือ", style: TextStyle(fontSize: 22)),
                        Text("$_area ตร.ม.", style: TextStyle(fontSize: 22)),
                      ],
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              ),

              // TextField ความกว้าง
              TextField(
                controller: _widthCtrl,
                keyboardType: TextInputType.number,
                decoration: _textFieldStyle.copyWith(
                  label: Text("ความกว้าง"),
                  hint: Text("กรอกความกว้าง"),
                ),
              ),
              SizedBox(height: 10),

              // TextField ความยาว
              TextField(
                controller: _lengthCtrl,
                keyboardType: TextInputType.number,
                decoration: _textFieldStyle.copyWith(
                  label: Text("ความยาว"),
                  hint: Text("กรอกความยาว"),
                ),
              ),
              SizedBox(height: 10),

              // ปุ่มคำนวณ
              Align(
                alignment: Alignment.center,
                child: ElevatedButton(
                  onPressed: _calReg,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink[400],
                    padding: EdgeInsets.symmetric(vertical: 15, horizontal: 40),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    "คำนวณ",
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
