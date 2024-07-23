import 'package:flutter/material.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class SignupForm extends StatefulWidget {
  @override
  _SignupFormState createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  int _currentStep = 0;

  void _nextStep() {
    setState(() {
      if (_currentStep < 2) _currentStep++;
    });
  }

  void _previousStep() {
    setState(() {
      if (_currentStep > 0) _currentStep--;
    });
  }

  Widget _buildBackButton(Icon icon) {
    return GestureDetector(
      onTap: _previousStep,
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
                  offset: Offset(0, 4))
            ]),
        //shape: CircleBorder(),
      ),
    );
  }

  Widget _buildContinueButton() {
    return GestureDetector(
      onTap: _nextStep,
      child: Container(
        height: 50,
        width: double.infinity,
        margin: EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          gradient: LinearGradient(
            colors: [
              ColorConstants.gradientFirstColor,
              ColorConstants.gradientSecondColor
            ],
          ),
        ),
        child: Center(
          child: Text(
            "${_currentStep == 0 ? "Join turbo credit" : "Continue"}",
            style: TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }

  Widget _buildStep(int step) {
    switch (step) {
      case 0:
        return Step1(
          onNext: _nextStep,
          onBack: _previousStep,
        );
      case 1:
        return Step2(
          onNext: _nextStep,
          onBack: _previousStep,
        );
      case 2:
        return Step3(
          onNext: _nextStep,
          onBack: _previousStep,
        );
      default:
        return Step1(
          onNext: _nextStep,
          onBack: _previousStep,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
                top: 60,
                left: 10,
                child: Text(
                  'Signup',
                  style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                      fontSize: 20),
                )),
            Padding(
              padding: const EdgeInsets.only(top: 90.0),
              child: _buildStep(_currentStep),
            ),
            Positioned(
              top: 10,
              left: 10,
              child: _currentStep > 0
                  ? _buildBackButton(Icon(Icons.arrow_back_sharp))
                  : Container(),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: _currentStep > 0
                  ? _buildBackButton(Icon(Icons.question_mark))
                  : Container(),
            ),
            Positioned(
              bottom: _currentStep == 0
                  ? 280
                  : _currentStep == 2
                      ? 450
                      : 30,
              left: 0,
              right: 0,
              child: Center(child: _buildContinueButton()),
            ),
          ],
        ),
      ),
    );
  }
}

class Step1 extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;

  Step1({required this.onNext, required this.onBack});

  @override
  State<Step1> createState() => _Step1State();
}

class _Step1State extends State<Step1> {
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
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Name Title and Field
              Text(
                'Email',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              _buildRoundedTextField(_emailController, 'Enter email'),

              SizedBox(height: 20),

              // Address Title and Fields
              Text(
                'Phone Number',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              _buildRoundedTextField(_phoneController, '1+(000) 000-0000'),
              SizedBox(height: 10),

              Text(
                'Password',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              _buildRoundedTextField(
                  _passwordController, 'Enter your password'),
              SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Icon(
                    Icons.check,
                    size: 15,
                  ),
                  Text(
                    'Must be at least 8 characters long',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(
                    Icons.check,
                    size: 15,
                  ),
                  Text(
                    'Must not be very weak',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoundedTextField(
      TextEditingController controller, String hintText) {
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
            hintStyle: TextStyle(
                color: Color(
                  0xff888888,
                ),
                fontSize: 12,
                fontWeight: FontWeight.w400),
            border: InputBorder.none,
            suffixIcon: hintText == "Enter your password"
                ? Icon(Icons.remove_red_eye_outlined)
                : null,
            prefixIcon: hintText == "1+(000) 000-0000"
                ? Image.asset(
                    "assets/flag.png",
                    height: 20,
                    width: 20,
                  )
                : null),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter some text';
          }
          return null;
        },
      ),
    );
  }
}

class Step2 extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;

  Step2({required this.onNext, required this.onBack});

  @override
  State<Step2> createState() => _Step2State();
}

class _Step2State extends State<Step2> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _streetController = TextEditingController();
  final TextEditingController _houseNoController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _zipCodeController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _streetController.dispose();
    _houseNoController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _zipCodeController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900, 1),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        _dobController.text = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Name Title and Field
              Text(
                'Name',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 10),
              _buildRoundedTextField(_nameController, 'Enter your name'),

              SizedBox(height: 20),

              // Address Title and Fields
              Text(
                'Address',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 10),
              _buildRoundedTextField(_streetController, 'Street'),
              SizedBox(height: 10),
              _buildRoundedTextField(_houseNoController, 'House No'),
              SizedBox(height: 10),
              _buildRoundedTextField(_cityController, 'City'),
              SizedBox(height: 10),
              _buildRoundedTextField(_stateController, 'State'),
              SizedBox(height: 10),
              _buildRoundedTextField(_zipCodeController, 'Zip Code'),

              SizedBox(height: 20),

              // Date of Birth Title and Field
              Text(
                'Date of Birth',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 10),
              GestureDetector(
                onTap: () => _selectDate(context),
                child: AbsorbPointer(
                  child: _buildRoundedTextField(_dobController, 'DD/MM/YYYY'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoundedTextField(
      TextEditingController controller, String hintText) {
    return Container(
      decoration: BoxDecoration(
        color: ColorConstants.fieldColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: TextFormField(
        controller: controller,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          hintText: hintText,
          border: InputBorder.none,
          hintStyle: TextStyle(
              fontSize: 12,
              color: ColorConstants.hintColor,
              fontWeight: FontWeight.w400),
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
}

class Step3 extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;

  Step3({required this.onNext, required this.onBack});

  @override
  State<Step3> createState() => _Step3State();
}

class _Step3State extends State<Step3> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _streetController = TextEditingController();
  final TextEditingController _houseNoController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _zipCodeController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  bool _isChecked = false;

  @override
  void dispose() {
    _nameController.dispose();
    _streetController.dispose();
    _houseNoController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _zipCodeController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900, 1),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        _dobController.text = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Address Title and Fields
              Text(
                'SSN Number',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 10),
              _buildRoundedTextField(
                  _zipCodeController, 'social security number'),
              SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    height: 15,
                    width: 15,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      border: Border.all(color: Colors.black),
                    ),
                  ),
                  SizedBox(width: 8.0),
                  // Add some space between checkbox and text
                  Row(
                    children: [
                      Text(
                        'I understood the ',
                        style: TextStyle(
                            fontSize: 12.0,
                            fontWeight: FontWeight.w400,
                            color: ColorConstants.hintColor),
                      ),
                      Text(
                        'terms & privacy policy.',
                        style: TextStyle(
                            fontSize: 12.0,
                            fontWeight: FontWeight.w400,
                            decoration: TextDecoration.underline),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoundedTextField(
      TextEditingController controller, String hintText) {
    return Container(
      decoration: BoxDecoration(
        color: ColorConstants.fieldColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: TextFormField(
        controller: controller,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          hintText: hintText,
          border: InputBorder.none,
          hintStyle: TextStyle(
              fontSize: 12,
              color: ColorConstants.hintColor,
              fontWeight: FontWeight.w400),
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
}
