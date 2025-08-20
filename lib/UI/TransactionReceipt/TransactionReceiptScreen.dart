import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sks_ticket_view/sks_ticket_view.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/app.dart';

class TransactionReceiptScreen extends StatelessWidget {
  const TransactionReceiptScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.all(15.sp),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              ColorConstants.pinkColor,
              ColorConstants.blueColor1,
              ColorConstants.cyanColor,
            ],
          ),
        ),
        child: SizedBox(height: size.height * 0.8, child: SKSTicketView(
          backgroundPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 20),
          backgroundColor: Color(0xFF8F1299),
          contentPadding: EdgeInsets.symmetric(vertical: 24, horizontal: 0),
          triangleAxis: Axis.vertical,
          borderRadius: 6,
          drawDivider: true,
          trianglePos: .5,
          circleDash: true,
          drawArc: true,
          dividerPadding: 5,
          dividerColor: Color(0xFF8F1299),
          dashWidth: 5,
          child: Container(
            child: Column(
              children: <Widget>[
                Expanded(
                  flex: 5,
                  child: Container(
                    padding: EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Text(
                              'DRAKE',
                              style: GoogleFonts.poppins(
                                  color: Colors.black,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700),
                            ),
                            Expanded(child: Container()),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'Price: ',
                                    style: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400),
                                  ),
                                  TextSpan(
                                    text: '\$15.00',
                                    style: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 14),
                        Text(
                          'VR Tickets, General Admission',
                          style: GoogleFonts.poppins(
                              color: Colors.black,
                              fontSize: 14,
                              fontWeight: FontWeight.w300),
                        ),
                        SizedBox(height: 14),
                        Text(
                          'Madison Square Garden, NY',
                          style: GoogleFonts.poppins(
                              color: Colors.black,
                              fontSize: 14,
                              fontWeight: FontWeight.w300),
                        ),
                        SizedBox(height: 14),
                        Text(
                          'November 30,2020, 7:00PM',
                          style: GoogleFonts.poppins(
                              color: Colors.black,
                              fontSize: 14,
                              fontWeight: FontWeight.w500),
                        ),
                        SizedBox(height: 14),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'Price: ',
                                style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400),
                              ),
                              TextSpan(
                                text: '\$15.00',
                                style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  flex: 5,
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 30),
                    child: Image.asset('assets/qr_placeholder.png'),
                  ),
                ),
              ],
            ),
          ),
        )),
      ),
    );
  }
}
