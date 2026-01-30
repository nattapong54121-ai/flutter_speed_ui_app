import 'package:flutter/material.dart';
import 'package:flutter_speed_ui_app/view/a01_page_ui.dart';
import 'package:flutter_speed_ui_app/view/b01_page_ui.dart';
import 'package:flutter_speed_ui_app/view/c01_page_ui.dart';
import 'package:flutter_speed_ui_app/view/d01_page_ui.dart';
import 'package:flutter_speed_ui_app/view/e01_page_ui.dart';

class HomeUI extends StatelessWidget {
  const HomeUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // สีพื้นหลังม่วงเข้มตามรูป
      backgroundColor: const Color(0xFF2A003D), 
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0), // เว้นขอบซ้ายขวา
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // รูปภาพด้านบน (คนนั่งทำงาน)
                Image.asset(
                  'assets/images/img1.png', 
                  height: 250, // ปรับขนาดตามความเหมาะสม
                ),
                const SizedBox(height: 30),

                // ปุ่ม 1: สีชมพู (ไปหน้า A)
                _buildNavButton(
                  context, 
                  "Go to A Page", 
                  const Color(0xFFF48FB1), // สีชมพู
                  const A01PageUI()
                ),

                // ปุ่ม 2: สีน้ำเงินเข้ม (ไปหน้า B)
                _buildNavButton(
                  context, 
                  "Go to B Page", 
                  const Color(0xFF1E3A8A), // สีน้ำเงิน
                  const B01PageUI()
                ),

                // ปุ่ม 3: สีเขียว (ไปหน้า C)
                _buildNavButton(
                  context, 
                  "Go to C Page", 
                  const Color(0xFF00C853), // สีเขียว
                  const C01PageUI()
                ),

                // ปุ่ม 4: สีฟ้าอมเขียว (ไปหน้า D)
                _buildNavButton(
                  context, 
                  "Go to D Page", 
                  const Color(0xFF26A69A), // สีฟ้า Teal
                  const D01PageUI()
                ),

                // ปุ่ม 5: สีส้ม (ไปหน้า E)
                _buildNavButton(
                  context, 
                  "Go to E Page", 
                  const Color(0xFFFF9800), // สีส้ม
                  const E01PageUI()
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ฟังก์ชันสร้างปุ่มดีไซน์เหมือนกัน (ลดการเขียนโค้ดซ้ำ)
  Widget _buildNavButton(BuildContext context, String title, Color color, Widget page) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15), // เว้นระยะห่างระหว่างปุ่ม
      width: double.infinity, // ความกว้างเต็มจอ
      height: 55, // ความสูงปุ่ม
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color, // สีปุ่ม
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15), // มุมมน
          ),
          elevation: 5, // เงาปุ่ม
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 18, 
            fontWeight: FontWeight.bold, 
            color: Colors.white // ตัวหนังสือสีขาว
          ),
        ),
      ),
    );
  }
}