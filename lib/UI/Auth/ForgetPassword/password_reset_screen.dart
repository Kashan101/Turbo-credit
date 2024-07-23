import 'package:flutter/material.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';


class PasswordResetScreen extends StatefulWidget {
  const PasswordResetScreen({super.key});

  @override
  State<PasswordResetScreen> createState() => _PasswordResetScreenState();
}

class _PasswordResetScreenState extends State<PasswordResetScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildBackButton(Icon(Icons.arrow_back_sharp)),
                    _buildBackButton(Icon(Icons.question_mark)),
                  ],
                ),
                  SizedBox(height: 50,),
                Text(
                  'New Password',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                _buildRoundedTextField(_passwordController, 'Enter your email or phone number'),

                SizedBox(height: 20),
                Text(
                  'Confirm Password',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                _buildRoundedTextField(_confirmPasswordController, 'Enter your password'),
                SizedBox(height: 10),
                Row(
                  children: [
                    Icon(Icons.check, size: 15),
                    Text(
                      'Must be at least 8 characters long',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.check, size: 15),
                    Text(
                      'Must not be very weak',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
                SizedBox(height: 10),

                _buildSubmitButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRoundedTextField(TextEditingController controller, String hintText) {
    return Container(
      decoration: BoxDecoration(
        color: ColorConstants.fieldColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: TextFormField(
        controller: controller,
        obscureText: hintText.contains('password'), // Obscure text for password fields
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          hintText: hintText,
          hintStyle: TextStyle(color: Color(0xff888888), fontSize: 12, fontWeight: FontWeight.w400),
          border: InputBorder.none,
          suffixIcon: hintText.contains('password') ? Icon(Icons.remove_red_eye_outlined) : null,
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter some text';
          }
          if (controller == _confirmPasswordController && value != _passwordController.text) {
            return 'Passwords do not match';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildSubmitButton() {
    return GestureDetector(
      onTap: () {
        if (_formKey.currentState!.validate()) {
          // Perform password reset logic
        }
      },
      child: Container(
        height: 44,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          gradient: LinearGradient(
            colors: [ColorConstants.gradientFirstColor, ColorConstants.gradientSecondColor],
          ),
        ),
        child: Center(
          child: Text(
            "Reset Password",
            style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }

  Widget _buildBackButton(Icon icon) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        height: 40,
        width: 40,
        child: icon,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Color(0xffF5F5F5),
          boxShadow: [
            BoxShadow(
              spreadRadius: 0,
              color: Colors.black45,
              blurRadius: 2,
              offset: Offset(0, 4),
            ),
          ],
        ),
      ),
    );
  }

}
