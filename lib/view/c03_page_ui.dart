import 'package:flutter/material.dart';

class C03PageUI extends StatefulWidget {
  const C03PageUI({super.key});

  @override
  State<C03PageUI> createState() => _C03PageUIState();
}

class _C03PageUIState extends State<C03PageUI> {
  bool isChecked = false; // ตัวแปรสำหรับ Checkbox

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start, // จัดเนื้อหาชิดซ้าย
              children: [
                // 1. ไอคอน H เล็กๆ มุมขวา (จัดชิดขวา)
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFF00C853), width: 1.5),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: const Center(
                      child: Text(
                        "H",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF00C853),
                          height: 1.0,
                        ),
                      ),
                    ),
                  ),
                ),
                
                const SizedBox(height: 10),

                // 2. หัวข้อ Create your account
                const Center(
                  child: Text(
                    "Create your account",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
                
                const SizedBox(height: 30),

                // 3. ช่องกรอก Name
                _buildLabelText("Name"),
                const SizedBox(height: 5),
                _buildTextField(hintText: "ex: jon smith", obscureText: false),
                
                const SizedBox(height: 15),

                // 4. ช่องกรอก Email
                _buildLabelText("Email"),
                const SizedBox(height: 5),
                _buildTextField(hintText: "ex: jon.smith@email.com", obscureText: false),

                const SizedBox(height: 15),

                // 5. ช่องกรอก Password
                _buildLabelText("Password"),
                const SizedBox(height: 5),
                _buildTextField(hintText: "•••••••••", obscureText: true),

                const SizedBox(height: 15),

                // 6. ช่องกรอก Confirm password
                _buildLabelText("Confirm password"),
                const SizedBox(height: 5),
                _buildTextField(hintText: "•••••••••", obscureText: true),

                const SizedBox(height: 15),

                // 7. Checkbox Terms & Policy
                Row(
                  children: [
                    Checkbox(
                      value: isChecked,
                      activeColor: const Color(0xFF00C853),
                      onChanged: (value) {
                        setState(() {
                          isChecked = value!;
                        });
                      },
                      side: BorderSide(color: Colors.grey.shade400),
                    ),
                    Expanded(
                      child: RichText(
                        text: const TextSpan(
                          text: "I understood the ",
                          style: TextStyle(color: Colors.black, fontSize: 14),
                          children: [
                            TextSpan(
                              text: "terms & policy.",
                              style: TextStyle(color: Color(0xFF00C853)), // สีเขียว
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // 8. ปุ่ม SIGN UP
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00C853), // สีเขียวสด
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 3,
                    ),
                    onPressed: () {
                      // Sign Up Logic
                    },
                    child: const Text(
                      "SIGN UP",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // 9. or sign up with
                const Center(
                  child: Text(
                    "or sign up with",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),

                const SizedBox(height: 15),

                // 10. ปุ่ม Social (Google, FB, Twitter)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildSocialButton('assets/icon/google.png'),
                    const SizedBox(width: 15),
                    _buildSocialButton('assets/icon/facebook1.png'),
                    const SizedBox(width: 15),
                    _buildSocialButton('assets/icon/twitter.png'),
                  ],
                ),

                const SizedBox(height: 20),

                // 11. Have an account? SIGN IN
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Have an account? ",
                      style: TextStyle(color: Colors.grey),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context); // กลับไปหน้า Login (C02)
                      },
                      child: const Text(
                        "SIGN IN",
                        style: TextStyle(
                          color: Color(0xFF00C853),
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
      ),
    );
  }

  // Helper Widget สำหรับสร้าง Label หัวข้อ
  Widget _buildLabelText(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: Colors.grey, 
        fontWeight: FontWeight.bold,
        fontSize: 14,
      ),
    );
  }

  // Helper Widget สำหรับสร้างช่องกรอกข้อความ
  Widget _buildTextField({required String hintText, required bool obscureText}) {
    return TextField(
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey.shade400),
        filled: true,
        fillColor: Colors.grey.shade50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      ),
    );
  }

  // Helper Widget สำหรับสร้างปุ่ม Social
  Widget _buildSocialButton(String assetPath) {
    return Container(
      width: 60,
      height: 40,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Image.asset(assetPath, fit: BoxFit.contain),
    );
  }
}