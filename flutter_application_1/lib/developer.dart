// ignore: file_names
import 'package:flutter/material.dart';
import 'drawer.dart';

class DeveloperPage extends StatelessWidget {
  const DeveloperPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ຂໍ້ມູນຜູ້ຜັດທະນາ (Developer)'),
        backgroundColor: Colors.orange,
      ),
      drawer: const MyDrawer(),
      body: Center(
        // ใช้ Layout ที่ซับซ้อนขึ้น เช่น SingleChildScrollView เพื่อรองรับเนื้อหามาก
        child: SingleChildScrollView( 
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              // **ส่วนที่ต้องมีรูปภาพนักศึกษา** // ใช้ CircleAvatar หรือ Container ตกแต่งรูปภาพ
              Container( // ตัวอย่าง Widget นอกเหนือ/ตกแต่ง
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                  border: Border.all(color: Colors.amber, width: 4),
                ),
                child: CircleAvatar(
                  radius: 80,
                  // **สำคัญ:** ใช้รูปของนักศึกษาเอง
                  backgroundImage: AssetImage('bank.jpeg'), 
                  backgroundColor: Colors.grey.shade200,
                ),
              ),
              const SizedBox(height: 30),
              
              // **ส่วนที่ต้องแสดง ชื่อ-นามสกุล**
              const Text(
                'Mr. Bank', // **ใส่ชื่อ-นามสกุลของคุณ**
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: Colors.deepOrange,
                  fontFamily: 'Montserrat', // ใช้ Font ที่แตกต่าง
                ),
              ),
              const Text(
                'ລະຫັດນັກສືກສາ: 66xxxxxxxx', // **ใส่รหัสของคุณ**
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 20),
              
              // **ใช้ Card และ ListTile สำหรับข้อมูลเพิ่มเติม**
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: const ListTile(
                  leading: Icon(Icons.school, color: Colors.blue),
                  title: Text('ສາຂາ: ແອບີ2'),
                  subtitle: Text('ມະຫາວິທະຍາໄລ ລາວທ໋ອບ'),
                ),
              ),
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: const ListTile(
                  leading: Icon(Icons.email, color: Colors.green),
                  title: Text('Email: vatthana@gmail.com'),
                  subtitle: Text('ຕິດຕໍ່ຜູ້ຜັດທະນາ'),
                ),
              ),
              const SizedBox(height: 30),
              // ตัวอย่างการใช้ Widget นอกเหนือ เช่น LinearProgressIndicator
              const Text('ຄວາມເຊື່ອຊານ Flutter', style: TextStyle(fontSize: 16)),
              const LinearProgressIndicator(
                value: 0.8, // 80%
                backgroundColor: Colors.grey,
                color: Colors.lightGreen,
                minHeight: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }
}