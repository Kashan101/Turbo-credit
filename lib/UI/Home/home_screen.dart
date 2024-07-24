
import 'package:flutter/material.dart';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double rangeStart = 30;
  double rangeEnd = 70;
  bool visibility=false ;

  @override
  Widget build(BuildContext context) {
   final screenHeight= MediaQuery.of(context).size.height;
   final screenWidth= MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                         Text("Home"),
                          Transform.scale(
                            scale: 0.5, // Adjust the value to resize the switch
                            child: Switch(
                              value: false,
                              trackOutlineColor:MaterialStateProperty.all(Color(0xffE0E0E0)) ,
                              activeTrackColor: Color(0xffE0E0E0),
                              inactiveTrackColor: Color(0xffE0E0E0),
                              inactiveThumbColor: Colors.white,
                              onChanged: (v){}
                            ),
                          ),
                        ],
                      ),
                      Card(
                        elevation: 5,
                        child: Container(
                          height: 156,
                          padding: EdgeInsets.symmetric(horizontal:16 ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                               Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                 children: [Text("Credit Score",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w700,),), Text("\$120",style: TextStyle(fontSize: 21,fontWeight: FontWeight.w500,color: ColorConstants.appPrimaryColor),)],
                               ),
                              Center(
                                child: CustomProgressBar(progress: 0.6),
                              ),
                               Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                 children: [Text("66%",style: TextStyle(fontSize: 13,fontWeight: FontWeight.w500,color: ColorConstants.appPrimaryColor),), Text("Jul",style: TextStyle(fontSize: 13,fontWeight: FontWeight.w500,color: ColorConstants.appPrimaryColor),)],
                               ),
                              SizedBox(height: 15,),
                              SizedBox(
                                  width: double.infinity,
                                  child: CustomElevatedButton()),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 20,),
                      CustomContainer(),
                      SizedBox(height: 20,),
                      Center(
                        child: Container(
                          width: double.infinity,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.grey[300],
                              border: Border.all(color: Colors.white,width: 2)
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Center(
                                    child: Image.asset(
                                      'assets/unlock_pic.png', // Replace with your image asset
                                      height: 50,
                                      width: 50,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  SizedBox(height: 10),

                                  ExpansionTile(
                                    title: Row(
                                      children: [
                                        Expanded(child: Text('Pay One Time Manage Your Finance Build Your Credit', style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: ColorConstants.appPrimaryColor,
                                        ),)),
                                        // Icon(
                                        //  Icons.arrow_forward_ios,
                                        //   size: 16,
                                        //   color: Colors.grey[600], // Closed icon color
                                        // ),
                                        SizedBox(width: 8),
                                        Visibility(
                                          visible: visibility , // Manage visibility based on your logic
                                          child: Icon(
                                            Icons.arrow_forward_ios,
                                            size: 24,
                                            color: Colors.grey[600], // Open icon color
                                          ),
                                        ),
                                      ],
                                    ),

                                    collapsedIconColor: Colors.transparent,
                                    iconColor: Colors.transparent,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Fill Turbo Features',
                                              style: TextStyle(fontWeight: FontWeight.bold),
                                            ),
                                            SizedBox(height: 10),
                                            Text('- Point 1'),
                                            Text('- Point 2'),
                                            Text('- Point 3'),
                                            Text('- Point 4'),
                                          ],
                                        ),
                                      ),
                                    ],
                                    tilePadding: EdgeInsets.zero,
                                    backgroundColor: Colors.transparent,
                                    collapsedBackgroundColor: Colors.transparent,
                                    maintainState: true,
                                    onExpansionChanged: (expanded) {
                                      if (expanded) {
                                        // Handle expanded state
                                        setState(() {
                                          visibility=true;

                                        });
                                        print('Expanded${visibility}');

                                      } else {
                                        // Handle collapsed state
                                        setState(() {
                                          visibility=false;

                                        });
                                        print('Collapsed${visibility}');


                                      }
                                    },
                                  ),
                                  Container(
                                width: double.infinity,
                              height: 35,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  gradient: LinearGradient(
                                    colors: [
                                      ColorConstants.gradientFirstLightBlueColor,
                                      Colors.lightBlue.shade300
                                    ]
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                        spreadRadius: 0,
                                        blurRadius: 4,
                                        color: Colors.black26,
                                        offset:Offset(0,4)
                                    )
                                  ]
                              ),
                              child:   Center(
                                child: Text(
                                  "Unlock Golden Premium Features",
                                  style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700),
                                ),
                              ),
                            ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                height: 90,
                width: MediaQuery.of(context).size.width,

                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10))),
                child: Center(
                  child: Container(
                    height: 61,
                    width: screenWidth*.55,
                   padding: EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.5),
                      gradient: LinearGradient(
                        colors: [
                          ColorConstants.gradientFirstColor,
                          ColorConstants.gradientSecondColor,
                        ]
                      )
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 24,
                            child: SvgPicture.asset("assets/home_icon.svg",color: ColorConstants.iconColor,)),
                        CircleAvatar(
                          backgroundColor: Colors.transparent,
                          radius: 24,

                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset("assets/credit.svg"),
                              SizedBox(height: 2,),

                              Text("Credit",style: TextStyle(fontSize: 8,fontWeight: FontWeight.w400,fontFamily: "Inter",color: Colors.white),)

                            ],
                          ),
                        ),
                        CircleAvatar(
                          backgroundColor: Colors.transparent,
                          radius: 24,

                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              SvgPicture.asset("assets/wallet_icon.svg"),
                              SizedBox(height: 2,),
                              Text("Account",style: TextStyle(fontSize: 8,fontWeight: FontWeight.w400,fontFamily: "Inter",color: Colors.white))
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomProgressBar extends StatelessWidget {
  final double progress;

  CustomProgressBar({required this.progress});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 10,
          decoration: BoxDecoration(
            color: Color(0xffDBDBDB),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Container(
            width: MediaQuery.of(context).size.width * progress,
            height: 10,
            color: Color(0xff5927CC),
          ),
        ),
      ],
    );
  }
}

class CustomElevatedButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 35,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
         spreadRadius: 0,
            blurRadius: 4,
         color: Colors.black26,
              offset:Offset(0,4)
          )
        ]
      ),
      child:   Center(
        child: Text(
          "Credit Score",
          style: TextStyle(
              fontSize: 13,
              color: Colors.black45,
              fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}

class CustomContainer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff5E21EE), Color(0xffC84DAC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(15),
      ),
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              'assets/wallet.png', // Replace with your image URL or asset path
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Unlimited time offer',
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.w400),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Get \$25 when you refer a friend',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward,
                      color: Colors.white,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

///
class GradientText extends StatelessWidget {
  final String text;
  final Gradient gradient;
  final TextStyle style;

  GradientText(this.text,
      {required this.gradient, this.style = const TextStyle()});

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => gradient.createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      child: Text(
        text,
        style: style,
      ),
    );
  }
}







