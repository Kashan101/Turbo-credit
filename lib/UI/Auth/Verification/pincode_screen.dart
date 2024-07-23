import 'package:flutter/material.dart';
import 'package:turbo_credit/UI/Auth/Verification/confirm_pincode_screen.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';




class PinCodeScreen extends StatefulWidget {


  @override
  State<PinCodeScreen> createState() => _PinCodeScreenState();
}

class _PinCodeScreenState extends State<PinCodeScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();
  TextEditingController _controller = TextEditingController();
  int _pinLength = 4;
  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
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

                Column(

                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildBackButton(Icon(Icons.arrow_back_sharp)),
                        _buildBackButton(Icon(Icons.question_mark)),
                      ],
                    ),
                    SizedBox(height: 10,),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text("Pin code",style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                      ),
                    ),
                    const SizedBox(height: 5,),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_pinLength, (index) {
                        return Container(
                          margin: EdgeInsets.symmetric(horizontal: 8.0),
                          width: 16.0,
                          height: 16.0,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.black, width: 1.0),
                            color: index < _controller.text.length ? Colors.black : Colors.transparent,
                          ),
                        );
                      }),
                    ),
                    SizedBox(height: 20.0),
                    Container(
                      width: 0,
                      height: 0,
                      child: TextField(
                        controller: _controller,
                        maxLength: _pinLength,
                        keyboardType: TextInputType.number,
                        style: TextStyle(color: Colors.transparent),
                        cursorColor: Colors.transparent,
                        decoration: InputDecoration(
                          counterText: "",
                        ),
                        autofocus: true,
                      ),
                    ),
                    const SizedBox(height: 15,),

                    _buildContinueButton(),
                    const SizedBox(height: 10,),



                  ],
                )



              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackButton(Icon icon) {
    return GestureDetector(
      onTap: (){
       Navigator.pop(context);
      },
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
                  offset: Offset(0,4)
              )
            ]
        ),
        //shape: CircleBorder(),

      ),
    );
  }


  Widget _buildContinueButton() {
    return GestureDetector(
      onTap:(){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>ConfirmPinCodeScreen()));
      } ,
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
            "Continue",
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
    return Flexible(
      child: Container(
        height: 44,
        width: 56,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: ColorConstants.fieldColor

        ),
      ),
    );
  }
}