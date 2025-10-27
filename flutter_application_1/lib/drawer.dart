import 'package:flutter/material.dart';

// สร้างเป็น StatefulWidget หรือ StatelessWidget ก็ได้
class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          // หัวข้อด้านบนของ Drawer (DrawerHeader)
          const UserAccountsDrawerHeader(
            accountName: Text('vatthana'),
            accountEmail: Text('vatthana@gmail.com'),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              backgroundImage: AssetImage('bank.jpeg'), 
            ),
            decoration: BoxDecoration(
              color: Colors.deepPurple, // ใช้สีสันที่สวยงาม
            ),
          ),

          // รายการเมนู 1: หน้าหลัก
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('ຫນ້າຫລັກ (Home)'),
            onTap: () {
              // ปิด Drawer และนำทางไปที่หน้า ' / '
              Navigator.popAndPushNamed(context, '/'); 
            },
          ),

          // รายการเมนู 2: รายการสินค้า
          ListTile(
            leading: const Icon(Icons.shopping_cart),
            title: const Text('ລາຍການສິນຄ້າ (Product)'),
            onTap: () {
              // ปิด Drawer และนำทางไปที่หน้า ' /products '
              Navigator.popAndPushNamed(context, '/products'); 
            },
          ),

          // รายการเมนู 3: ข้อมูลผู้พัฒนา
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('ຜູ້ຜັດທະນາ (Developer)'),
            onTap: () {
              // ปิด Drawer และนำทางไปที่หน้า ' /developer '
              Navigator.popAndPushNamed(context, '/developer'); 
            },
          ),
          
          // ตัวอย่างการใช้ Divider และ Widget อื่นๆ
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text('Version 1.0', style: TextStyle(color: Colors.grey)),
          ),
        ],
      ),
    );
  }
}