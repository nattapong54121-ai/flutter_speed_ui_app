import 'package:flutter/material.dart';

class B03PageUI extends StatelessWidget {
  const B03PageUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 1. หัวข้อ Create Account
                const Text(
                  "Create Account",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F41BB), // สีน้ำเงินธีมหลัก
                  ),
                ),
                const SizedBox(height: 10),

                // 2. ข้อความรอง
                const Text(
                  "Create an account so you can explore all the\nexisting jobs",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 40),

                // 3. ช่องกรอก Email
                TextField(
                  decoration: InputDecoration(
                    hintText: "Email",
                    filled: true,
                    fillColor: const Color(0xFFF1F4FF), // สีพื้นหลังฟ้าอ่อน
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    // เพิ่มลูกเล่น: ถ้ากดเลือกช่องนี้ให้ขอบเป็นสีน้ำเงิน (ตามรูปต้นฉบับ)
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Color(0xFF1F41BB), width: 1.5),
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                  ),
                ),
                const SizedBox(height: 20),

                // 4. ช่องกรอก Password
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "Password",
                    filled: true,
                    fillColor: const Color(0xFFF1F4FF),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                  ),
                ),
                const SizedBox(height: 20),

                // 5. ช่องกรอก Confirm Password
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "Confirm Password",
                    filled: true,
                    fillColor: const Color(0xFFF1F4FF),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                  ),
                ),
                
                const SizedBox(height: 40),

                // 6. ปุ่ม Sign up
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1F41BB),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 5,
                      shadowColor: const Color(0xFF1F41BB).withOpacity(0.5),
                    ),
                    onPressed: () {
                      // Sign up action
                    },
                    child: const Text(
                      "Sign up",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // 7. ปุ่ม Already have an account (ย้อนกลับไป B02)
                TextButton(
                  onPressed: () {
                    Navigator.pop(context); // ย้อนกลับไปหน้า Login
                  },
                  child: const Text(
                    "Already have an account",
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // 8. Or continue with
                const Text(
                  "Or continue with",
                  style: TextStyle(
                    color: Color(0xFF1F41BB),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),

                // 9. ปุ่ม Social Media
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildSocialButton('assets/icon/google.png'),
                    const SizedBox(width: 15),
                    _buildSocialButton('assets/icon/facebook1.png'),
                    const SizedBox(width: 15),
                    _buildSocialButton('assets/icon/apple.png'),
                  ],
                ),
                
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ฟังก์ชันสร้างปุ่ม Social (ใช้แบบเดียวกับ B02 เพื่อความสวยงาม)
  Widget _buildSocialButton(String assetPath) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFECECEC),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Image.asset(
        assetPath,
        height: 25,
        width: 25,
      ),
    );
  }
}