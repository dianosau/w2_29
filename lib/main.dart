import 'package:flutter/material.dart';
import 'rectangle.dart';
import 'kinetic.dart';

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
        fontFamily: 'NotoSansThai',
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
      routes: {
        '/': (context) => MyHomePage(),
        '/rectangle': (context) => Rectangle(),
        '/kinetic': (context) => Kinetic(),
      },

      initialRoute: "/",
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // กำหนดพื้นหลังของ Scaffold ด้วย gradient
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.pink[200]!, Colors.blue[100]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ปุ่มแรก
              Container(
                constraints: BoxConstraints(
                  minWidth: 200,  // กำหนดขนาดขั้นต่ำของปุ่ม
                  minHeight: 70,  // กำหนดขนาดขั้นต่ำของปุ่ม
                ),
                decoration: BoxDecoration(
                  color: Colors.blue[800], // เปลี่ยนสีพื้นหลังปุ่มให้เข้มขึ้น
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3), // เพิ่มเงาเพื่อทำให้ปุ่มดูเด่นขึ้น
                      blurRadius: 8,
                      offset: Offset(4, 4),
                    ),
                  ],
                ),
                child: TextButton(
                  onPressed: () => {Navigator.pushNamed(context, '/rectangle')},
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white, // ให้ข้อความเป็นสีขาว
                    padding: EdgeInsets.all(16),
                  ),
                  child: Text(
                    "หาพื้นที่สี่เหลี่ยม",
                    style: TextStyle(fontSize: 30),
                  ),
                ),
              ),
              SizedBox(height: 30),
              // ปุ่มที่สอง
              Container(
                constraints: BoxConstraints(
                  minWidth: 200,  // กำหนดขนาดขั้นต่ำของปุ่ม
                  minHeight: 70,  // กำหนดขนาดขั้นต่ำของปุ่ม
                ),
                decoration: BoxDecoration(
                  color: Colors.pink[800], // เปลี่ยนสีพื้นหลังปุ่มให้เข้มขึ้น
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3), // เพิ่มเงาเพื่อทำให้ปุ่มดูเด่นขึ้น
                      blurRadius: 8,
                      offset: Offset(4, 4),
                    ),
                  ],
                ),
                child: TextButton(
                  onPressed: () => {Navigator.pushNamed(context, '/kinetic')},
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white, // ให้ข้อความเป็นสีขาว
                    padding: EdgeInsets.all(16),
                  ),
                  child: Text("คำนวนพลังงานจลน์", style: TextStyle(fontSize: 30)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
