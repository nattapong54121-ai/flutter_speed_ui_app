import 'package:flutter/material.dart';
import 'package:flutter_speed_ui_app/view/d02_page_ui.dart'; // import หน้า Login

class D03PageUI extends StatelessWidget {
  const D03PageUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        // ปุ่มย้อนกลับแบบมีกรอบ
        leading: Container(
          margin: const EdgeInsets.only(left: 10),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade200),
            borderRadius: BorderRadius.circular(10),
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. หัวข้อ Hello! Register...
              const Text(
                "Hello! Register to get\nstarted",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E232C),
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 30),

              // 2. ช่อง Username
              _buildTextField(hintText: "Username"),
              const SizedBox(height: 15),

              // 3. ช่อง Email
              _buildTextField(hintText: "Email"),
              const SizedBox(height: 15),

              // 4. ช่อง Password
              _buildTextField(hintText: "Password"),
              const SizedBox(height: 15),

              // 5. ช่อง Confirm Password
              _buildTextField(hintText: "Confirm password"),

              const SizedBox(height: 30),

              // 6. ปุ่ม Register (สีดำ)
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E232C), // สีดำ
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    // Register Action
                  },
                  child: const Text(
                    "Register",
                    style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // 7. Or Register with
              Row(
                children: [
                  Expanded(child: Divider(color: Colors.grey.shade300)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text("Or Register with", style: TextStyle(color: Colors.grey.shade600)),
                  ),
                  Expanded(child: Divider(color: Colors.grey.shade300)),
                ],
              ),

              const SizedBox(height: 30),

              // 8. ปุ่ม Social Media
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSocialButton('assets/icon/facebook1.png'),
                  _buildSocialButton('assets/icon/google.png'),
                  _buildSocialButton('assets/icon/apple.png'),
                ],
              ),

              const SizedBox(height: 50),

              // 9. Already have an account? Login Now
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Already have an account? ", style: TextStyle(color: Color(0xFF1E232C))),
                  GestureDetector(
                    onTap: () {
                      // กดแล้วไปหน้า Login (D02)
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const D02PageUI()),
                      );
                    },
                    child: const Text(
                      "Login Now",
                      style: TextStyle(
                        color: Color(0xFF35C2C1), // สีเขียว Teal
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Helper Widget สร้างช่องกรอกข้อความ (ลดโค้ดซ้ำ)
  Widget _buildTextField({required String hintText}) {
    return TextField(
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey.shade500),
        filled: true,
        fillColor: const Color(0xFFF7F8F9), // สีพื้นหลังเทาอ่อน
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFFE8ECF4)),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      ),
    );
  }

  // Helper Widget สร้างปุ่ม Social
  Widget _buildSocialButton(String assetPath) {
    return Expanded(
      child: Container(
        height: 55,
        margin: const EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFE8ECF4)),
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
        ),
        child: Center(
          child: Image.asset(
            assetPath,
            height: 25,
            width: 25,
          ),
        ),
      ),
    );
  }
}