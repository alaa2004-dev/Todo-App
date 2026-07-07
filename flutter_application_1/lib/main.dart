import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, // بالنص عموديًا
              crossAxisAlignment: CrossAxisAlignment.center, // بالنص أفقيًا
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('images/profile.png'),
                ),
                Container(
                  margin: EdgeInsets.symmetric(vertical: 20),
                  child: Text(
                    "Hello To Flutter",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Calistoga',
                    ),
                  ),
                ),
                // الحقل الأول: الإيميل
                Card(
                  color: const Color.fromARGB(255, 196, 194, 194),
                  margin: EdgeInsets.symmetric(vertical: 5),
                  child: Row(
                    children: [
                      Icon(Icons.email, color: Colors.black, size: 30),
                      SizedBox(width: 10),
                      Text(
                        "alaabk71@gmail.com",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontFamily: 'Calistoga',
                        ),
                      ),
                    ],
                  ),
                ),
                // الحقل الثاني: الهاتف
                Container(
                  width: 300,
                  color: const Color.fromARGB(255, 196, 194, 194),
                  margin: EdgeInsets.symmetric(vertical: 5),
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  child: Row(
                    children: [
                      Icon(Icons.phone, color: Colors.black, size: 30),
                      SizedBox(width: 10),
                      Text(
                        "+970 599 123 456",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontFamily: 'Calistoga',
                        ),
                      ),
                    ],
                  ),
                ),
                // الحقل الثالث: الموقع الإلكتروني
                Container(
                  width: 300,
                  color: const Color.fromARGB(255, 196, 194, 194),
                  margin: EdgeInsets.symmetric(vertical: 5),
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  child: Row(
                    children: [
                      Icon(Icons.web, color: Colors.black, size: 30),
                      SizedBox(width: 10),
                      Text(
                        "www.mywebsite.com",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontFamily: 'Calistoga',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
