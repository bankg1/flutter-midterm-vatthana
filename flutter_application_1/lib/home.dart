// ในไฟล์ home.dart

import 'package:flutter/material.dart';
import 'drawer.dart'; 
import 'product.dart'; // <<< ต้องแน่ใจว่าได้นำเข้า Product Class และ kProducts มาแล้ว

class HomePage extends StatelessWidget {
  // 1. ลบ const หน้า Constructor ออก เพื่อให้สามารถรัน logic ด้านล่างได้
  HomePage({super.key}); 

  // 2. Logic ในการดึงข้อมูล 2 รายการแรกจาก kProducts
  // kProducts ต้องถูกประกาศเป็น const List<Product> ใน product.dart
  final List<Product> featuredProducts = kProducts.take(2).toList(); 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ໜ້າຫຼັກ (Home Page)'),
        backgroundColor: Colors.lightBlue,
      ),
      drawer: const MyDrawer(),
      body: SingleChildScrollView( // ทำให้เนื้อหาสามารถเลื่อนได้
        child: Column(
          children: <Widget>[
            // ส่วนต้อนรับและภาพรวม
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20.0),
                    child: Image.asset(
                      'P18_jpg.webp', // รูปภาพในหน้า Home
                      width: 350,
                      height: 190,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'ສິນຄ້າແນະນຳປະຈຳວັນນີ້ ✨',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.indigo),
                  ),
                  const Divider(),
                ],
              ),
            ),
            
            // ----------------------------------------------------
            // ส่วนแสดงรายการสินค้าแนะนำ
            // ----------------------------------------------------
            ListView.builder(
              shrinkWrap: true, // สำคัญ: ต้องใช้เมื่อ ListView อยู่ใน SingleChildScrollView/Column
              physics: const NeverScrollableScrollPhysics(), // ปิดการ Scroll ใน ListView ย่อย
              itemCount: featuredProducts.length,
              itemBuilder: (context, index) {
                final product = featuredProducts[index];
                
                return Card( 
                  elevation: 5,
                  margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(10),
                    leading: ClipRRect(
                       borderRadius: BorderRadius.circular(8.0),
                       child: Image.asset(
                         product.image,
                         width: 60,
                         height: 60,
                         fit: BoxFit.cover,
                       ),
                    ),
                    title: Text(
                      product.name,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    subtitle: Text('ລາຄາ: ${product.price} ກີບ', style: const TextStyle(color: Colors.red)),
                    trailing: ElevatedButton(
                      onPressed: () {
                         ScaffoldMessenger.of(context).showSnackBar(
                           SnackBar(content: Text('กำลังนำคุณไปที่ ${product.name}')),
                         );
                        // Navigator.pushNamed(context, '/products'); // สามารถเปลี่ยนไปหน้า Product ได้
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber, 
                        foregroundColor: Colors.black,
                      ),
                      child: const Text('ດູ'),
                    ),
                  ),
                );
              },
            ),

            // ปุ่มเดิมสำหรับไปหน้าสินค้าทั้งหมด
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, '/products');
              },
              icon: const Icon(Icons.shopping_bag),
              label: const Text('ເບິ່ງສິນຄ້າທິງຫມົດ'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink, 
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}