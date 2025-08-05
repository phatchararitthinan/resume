import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Personal Info',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ข้อมูลส่วนตัว'),
        backgroundColor: Colors.pink,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // รูปตนเอง
            Center(
              child: CircleAvatar(
                radius: 60.0,
                backgroundImage: const AssetImage('assets/Screenshot_2025_08_05_084721.png',
                ),
              ),
            ),
            const SizedBox(height: 16.0),

            // ชื่อ-นามสกุล
            Text(
              'ชื่อ: พัชรฤทธินันต์',
              style: GoogleFonts.lato(
                fontSize: 18.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8.0),
            Text('นามสกุล: ทิมจรัส', style: GoogleFonts.lato(fontSize: 18.0)),
            const SizedBox(height: 16.0),

            // ภูมิลำเนา
            Text(
              'ภูมิลำเนา: นครสวรรค์',
              style: GoogleFonts.lato(fontSize: 18.0),
            ),
            const SizedBox(height: 16.0),

            // งานอดิเรก
            Text(
              'งานอดิเรก: ร้องเพลง, เล่นเกม, เที่ยว',
              style: GoogleFonts.lato(fontSize: 18.0),
            ),
            const SizedBox(height: 16.0),

            // ประวัติการศึกษา
            Text(
              'ประวัติการศึกษา:',
              style: GoogleFonts.lato(
                fontSize: 18.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              'ประถม: โรงเรียนบ้านตะคร้อ',
              style: GoogleFonts.lato(fontSize: 18.0),
            ),
            const SizedBox(height: 8.0),
            Text(
              'มัธยมต้น: โรงเรียนไพศาลีพิทยา',
              style: GoogleFonts.lato(fontSize: 18.0),
            ),
            const SizedBox(height: 8.0),
            Text(
              'มัธยมปลาย: โรงเรียนไพศาลีพิทยา ',
              style: GoogleFonts.lato(fontSize: 18.0),
            ),
            const SizedBox(height: 16.0),

            // ปุ่มต่างๆ
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                ElevatedButton(
                  onPressed: () {
                    print('กดปุ่ม Elevated');
                  },
                  child: const Text('Elevated'),
                ),
                const SizedBox(width: 10),
                OutlinedButton(
                  onPressed: () {
                    print('กดปุ่ม Outlined');
                  },
                  child: const Text('Outlined'),
                ),
                const SizedBox(width: 10),
                TextButton(
                  onPressed: () {
                    print('กดปุ่ม Text');
                  },
                  child: const Text('Text'),
                ),
              ],
            ),
            const SizedBox(height: 10.0),
            IconButton(
              onPressed: () {
                print('กดไอคอน Info');
              },
              icon: const Icon(Icons.info_outline),
              iconSize: 50,
              tooltip: 'ข้อมูล',
              color: Colors.blueGrey,
            ),
          ],
        ),
      ),
    );
  }
}
