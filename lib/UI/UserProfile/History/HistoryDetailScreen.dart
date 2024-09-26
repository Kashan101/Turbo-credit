import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sks_ticket_view/sks_ticket_view.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class HistoryDetailScreen extends StatelessWidget {
  const HistoryDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: ColorConstants.whiteColor,
      body: Padding(
        padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp),
        child: Column(
          children: [
            SizedBox(
                height: size.height * 0.8,
                child: SKSTicketView(
                  backgroundPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                  backgroundColor: ColorConstants.transparent,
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
                                          color: Colors.black, fontSize: 18, fontWeight: FontWeight.w700),
                                    ),
                                    Expanded(child: Container()),
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: 'Price: ',
                                            style: GoogleFonts.poppins(
                                                color: Colors.black, fontSize: 14, fontWeight: FontWeight.w400),
                                          ),
                                          TextSpan(
                                            text: '\$15.00',
                                            style: GoogleFonts.poppins(
                                                color: Colors.black, fontSize: 14, fontWeight: FontWeight.w600),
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
                                      color: Colors.black, fontSize: 14, fontWeight: FontWeight.w300),
                                ),
                                SizedBox(height: 14),
                                Text(
                                  'Madison Square Garden, NY',
                                  style: GoogleFonts.poppins(
                                      color: Colors.black, fontSize: 14, fontWeight: FontWeight.w300),
                                ),
                                SizedBox(height: 14),
                                Text(
                                  'November 30,2020, 7:00PM',
                                  style: GoogleFonts.poppins(
                                      color: Colors.black, fontSize: 14, fontWeight: FontWeight.w500),
                                ),
                                SizedBox(height: 14),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: 'Price: ',
                                        style: GoogleFonts.poppins(
                                            color: Colors.black, fontSize: 14, fontWeight: FontWeight.w400),
                                      ),
                                      TextSpan(
                                        text: '\$15.00',
                                        style: GoogleFonts.poppins(
                                            color: Colors.black, fontSize: 14, fontWeight: FontWeight.w400),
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
                            child: Image.asset(AssetsImages.compassImage),
                          ),
                        ),
                      ],
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
