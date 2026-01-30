import 'package:flutter/material.dart';
import 'package:flutter_speed_ui_app/view/c02_page_ui.dart';

class C01PageUI extends StatelessWidget {
  const C01PageUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. ภาพพื้นหลังเต็มจอ (img4.png)
          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Image.asset(
              'assets/images/img4.png',
              fit: BoxFit.cover, // ขยายภาพให้เต็มจอ
            ),
          ),
          
          // 2. เนื้อหาที่ซ้อนอยู่ด้านบน
          SafeArea(
            child: Column(
              children: [
                const Spacer(flex: 1), // ดันเนื้อหาลงมา

                // --- ส่วนโลโก้ตัว H ---
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text(
                      "H",
                      style: TextStyle(
                        fontSize: 70,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF00C853), // สีเขียวสด
                        height: 1.0, // จัดตำแหน่งตัวอักษรให้อยู่ตรงกลางเป๊ะๆ
                      ),
                    ),
                  ),
                ),
                
                const SizedBox(height: 20),

                // --- ข้อความ HOPE FOR HUMANITY ---
                const Text(
                  "HOPE FOR",
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                    letterSpacing: 2.0,
                    fontWeight: FontWeight.w500,
                    shadows: [
                      Shadow(color: Colors.black45, offset: Offset(0, 2), blurRadius: 4),
                    ],
                  ),
                ),
                const Text(
                  "HUMANITY",
                  style: TextStyle(
                    fontSize: 32,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2.0,
                    shadows: [
                      Shadow(color: Colors.black45, offset: Offset(0, 2), blurRadius: 4),
                    ],
                  ),
                ),

                const Spacer(flex: 2), // ดันข้อความล่างสุดลงไป

                // --- ส่วนปุ่มกดเพื่อเริ่มใช้งาน (Welcome to...) ---
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const C02PageUI()),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 40),
                    color: Colors.transparent, // ให้พื้นที่คลิกได้กว้างขึ้น
                    child: const Column(
                      children: [
                        Text(
                          "Welcome to",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF004D40), // สีเขียวเข้มมาก
                          ),
                        ),
                        Text(
                          "hope for humanity",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF004D40),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 40), // เว้นระยะขอบล่าง
              ],
            ),
          ),
        ],
      ),
    );
  }
}