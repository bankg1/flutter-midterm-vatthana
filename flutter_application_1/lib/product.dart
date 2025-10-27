// ในไฟล์ product.dart

import 'package:flutter/material.dart';
import 'drawer.dart'; // นำเข้า Drawer

// ----------------------------------------------------
// 1. CLASS: สร้าง Product Model (เพื่อให้โครงสร้างข้อมูลชัดเจน)
// ----------------------------------------------------
class Product {
  final String name;
  final double price;
  final String image;

  // Constructor ต้องเป็น const เพื่อให้ kProducts เป็น const ได้
  const Product({required this.name, required this.price, required this.image}); 
}

// ----------------------------------------------------
// 2. DATA: รายการสินค้า (ต้องเป็น const List<Product> และอยู่ด้านนอกสุด)
// ----------------------------------------------------
const List<Product> kProducts = [
  // ใช้ const ในการสร้าง object ทุกตัว
   Product(name: 'Ducati', price: 500000000, image: 'big.jpg'),
   Product(name: 'Ferrari', price: 4500000000, image: 'ferrari9.jpg'),
   Product(name: 'Lamborghini', price: 4200000000, image: 'lambo_jpg.jpg'),
   Product(name: 'Mcleren', price: 3500000000, image: 'P18_jpg.webp'),
   Product(name: 'S1000', price: 800000000, image: 's1000.jpg'),
   Product(name: 'Tank', price: 82000000000, image: 'tank.jpg'),
];

// ----------------------------------------------------
// 3. WIDGET: ProductPage (แสดงผลด้วย GridView.builder)
// ----------------------------------------------------
class ProductPage extends StatelessWidget {
  const ProductPage({super.key}); 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ລາຍການສິນຄ້າທັງໝົດ (Products)'),
        backgroundColor: Colors.teal, // สีสันสวยงาม
      ),
      drawer: const MyDrawer(),
      
      // ใช้ GridView.builder เพื่อแสดง Layout ที่ซับซ้อนและหลากหลาย
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 คอลัมน์
          childAspectRatio: 0.7, // ปรับอัตราส่วนให้เหมาะสมกับข้อมูล
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        
        itemCount: kProducts.length, // ใช้ kProducts
        
        itemBuilder: (context, index) {
          final product = kProducts[index]; // ดึงข้อมูลสินค้าตาม Index
          
          return Card( // Widget ที่หลากหลาย: Card
            elevation: 8,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ส่วนรูปภาพสินค้า
                Expanded( // Widget ที่หลากหลาย: Expanded
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                    child: Image.asset(
                      product.image, 
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                
                // ส่วนรายละเอียดสินค้า
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'ราคา:',
                        style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                      ),
                      Text(
                        '${product.price} ກີບ',
                        style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w800, fontSize: 18),
                      ),
                      const SizedBox(height: 5),
                      
                      // ปุ่มซื้อ (Widget ที่หลากหลาย: OutlinedButton)
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon( 
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('ເພິ່ມ ${product.name} ລົງໃນຕັກກ້າສິນຄ້າ')),
                            );
                          },
                          icon: const Icon(Icons.add_shopping_cart, size: 18),
                          label: const Text('ເພິ່ມຕັກກ້າສິນຄ້າ', style: TextStyle(fontSize: 14)),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.teal,
                            side: const BorderSide(color: Colors.teal),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}