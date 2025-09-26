import 'package:ecommerce_mobile/preference/color.dart';
import 'package:ecommerce_mobile/features/features.dart';
import 'package:flutter/material.dart';

class ThirdOnBoarding extends StatefulWidget {
  const ThirdOnBoarding({super.key});

  @override
  State<ThirdOnBoarding> createState() => _ThirdOnBoardingState();
}

class _ThirdOnBoardingState extends State<ThirdOnBoarding> {
  bool _savePassword = false;
  final _nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 50,
              width: 50,
              child: Icon(Icons.arrow_back, color: MainColors.primaryColor),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: const Color(0xffF5F5F5),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Welcome back!',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: MainColors.primaryColor,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Access your account securely by using your\nemail and password',
            ),
            const SizedBox(height: 34),
            TextBoxLogin(
              item: CustomTextBox(
                hintText: 'Username',
                icon: Icons.account_circle,
                isPassword: false,
              ),
            ),
            const SizedBox(height: 18),
            TextBoxLogin(
              item: CustomTextBox(
                hintText: 'Password',
                icon: Icons.lock_outline_rounded,
                isPassword: true,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Checkbox(
                  value: _savePassword,
                  onChanged: (value) {
                    setState(() {
                      _savePassword = value ?? false;
                    });
                  },
                  activeColor: MainColors.primaryColor,
                  side: BorderSide(color: Colors.grey, width: 1),
                ),
                Text("Save password", style: TextStyle(color: Colors.grey)),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    debugPrint("Forgot password clicked");
                  },
                  child: Text(
                    "Forgot password?",
                    style: TextStyle(color: Colors.orange),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => MainScreen()),
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 25),
                    backgroundColor: MainColors.primaryColor,
                    foregroundColor: MainColors.whiteColor,
                  ),
                  child: Text(
                    'Sign In',
                    style: TextStyle(
                      color: MainColors.whiteColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 34),
            Row(
              children: [
                Expanded(
                  child: Divider(
                    thickness: 1,
                    color: Colors.grey[300], // warna garis
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    "Or continue with",
                    style: TextStyle(
                      color: MainColors.primaryColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                Expanded(child: Divider(thickness: 1, color: Colors.grey[300])),
              ],
            ),
            const SizedBox(height: 34),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: Color(0xffF5F5F5),
                    padding: EdgeInsets.symmetric(vertical: 25),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Icon(Icons.email, color: Color(0xff000000)),
                      SizedBox(width: 8), // jarak antara icon & text
                      Text(
                        "Continue with Google",
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                          color: Color(0xff98A0A7),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: Color(0xffF5F5F5),
                    padding: EdgeInsets.symmetric(vertical: 25),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Icon(Icons.apple, color: Color(0xff000000)),
                      SizedBox(width: 8), // jarak antara icon & text
                      Text(
                        "Continue with Apple",
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                          color: Color(0xff98A0A7),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 50),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Didn't have an account?",
                      style: TextStyle(color: Color(0xff98A0A7)),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Sign In.',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
