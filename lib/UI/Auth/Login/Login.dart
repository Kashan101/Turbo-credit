
import 'package:flutter/material.dart';
import 'package:turbo_credit/UI/Auth/Verification/verification_screen.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class SignInScreen extends StatefulWidget {


  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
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
                Text('Sign in',style: TextStyle(color: Colors.black,fontWeight: FontWeight.w700,fontSize: 20),),
                const SizedBox(height: 10),

                // Name Title and Field
                const Text(
                  'Email and Phone Number',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                _buildRoundedTextField(_emailController, 'Enter your email or phone number'),
        
                const SizedBox(height: 20),
        
                const Text(
                  'Password',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                _buildRoundedTextField(_passwordController, 'Enter your password'),
                GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>VerificationScreen()));

                  },
                  child: Align(
                    alignment: Alignment.topRight,
                    child: const Text(
                      'Forgot password',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400,decoration: TextDecoration.underline),
                    ),
                  ),
                ),
                const SizedBox(height: 10,),
               Column(
                 children: [
                   Text("or"),
                   Text("pin code",style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                   ),
                   const SizedBox(height: 10,),

                   Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       ExtractedPinBox(),
                       SizedBox(width: 8,),
                       ExtractedPinBox(),
                       SizedBox(width: 8,),

                       ExtractedPinBox(),
                       SizedBox(width: 8,),

                       ExtractedPinBox(),
                     ],
                   ),
                   const SizedBox(height: 10,),

                   Align(
                     alignment: Alignment.topRight,
                     child: const Text(
                       'Forgot pin',
                       style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400,decoration: TextDecoration.underline),
                     ),
                   ),
                   const SizedBox(height: 10,),

                   _buildContinueButton(),
                   const SizedBox(height: 10,),

                   Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       const Text(
                         'Don’t have an account',
                         style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400,),
                       ),
                       const Text(
                         'Sign up',
                         style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                       ),
                     ],
                   ),

                 ],
               )
        
        
        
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
        decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            hintText: hintText,
            hintStyle: TextStyle(color: Color(0xff888888,),fontSize: 12,fontWeight: FontWeight.w400),
            border: InputBorder.none,
            suffixIcon: hintText=="Enter your password"?Icon(Icons.remove_red_eye_outlined):null,
            prefixIcon:hintText=="1+(000) 000-0000"?Image.asset("assets/flag.png",height: 20,width: 20,):null
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter some text';
          }
          return null;
        },

      ),
    );
  }


  Widget _buildContinueButton() {
    return GestureDetector(
      onTap:(){} ,
      child: Container(
        height: 44,
        width: double.infinity,
        //padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          gradient: LinearGradient(
            colors: [ColorConstants.gradientFirstColor, ColorConstants.gradientSecondColor],
          ),
        ),
        child: Center(
          child: Text(
            "Sign in",
            style: TextStyle(color: Colors.white, fontSize: 16,fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }

}

class ExtractedPinBox extends StatelessWidget {
  const ExtractedPinBox({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      width: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        color: ColorConstants.fieldColor

      ),
    );
  }
}