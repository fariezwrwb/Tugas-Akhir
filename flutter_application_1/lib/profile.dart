import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'navbar.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color.fromARGB(255, 255, 236, 189), Colors.white],
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.only(top: 60, left: 20, right: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Stack(
                    children: [
                      Container(
                        width: 450,
                        height: 280,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [ Color.fromARGB(255, 235, 235, 235), Colors.white]),
                          borderRadius: BorderRadius.circular(30),
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 2,
                              blurRadius: 7,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Padding(
                            padding: EdgeInsetsGeometry.only(bottom: 180),
                            child: Text(
                              "Profile",
                              style: GoogleFonts.poppins(
                                color: Colors.black,
                                fontSize: 30,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsetsGeometry.only(left: 30, top: 80),
                            child: Container(
                              width: 140,
                              height: 160,
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 0, 0, 0),
                                borderRadius: BorderRadius.circular(20),
                                image: const DecorationImage(
                                  image: AssetImage("assets/woochansanta.png"),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ), 
                          ), 
                        ],
                      ), Row(
                        children: [Padding(padding: EdgeInsetsGeometry.only(top: 90, left: 190),
                        child: Text('Name : Joo Woochan Santa', style: GoogleFonts.poppins(color: const Color.fromARGB(255, 80, 80, 80), fontSize: 15, fontWeight: FontWeight.w600),),)],
                      ), Row(
                        children: [Padding(padding: EdgeInsetsGeometry.only(top: 120, left: 190),
                        child: Text('Mobile : 0823-3812-0900', style: GoogleFonts.poppins(color: const Color.fromARGB(255, 80, 80, 80), fontSize: 15, fontWeight: FontWeight.w600),),)],
                      ), Row(
                        children: [Padding(padding: EdgeInsetsGeometry.only(top: 150, left: 190),
                        child: Text('E-mail : woochan@gmail.com', style: GoogleFonts.poppins(color: const Color.fromARGB(255, 80, 80, 80), fontSize: 15, fontWeight: FontWeight.w600),),)],
                      ), Row(
                        children: [Padding(padding: EdgeInsetsGeometry.only(top: 180, left: 190),
                        child: Text('Address : Jl. Merdeka No. 123', style: GoogleFonts.poppins(color: const Color.fromARGB(255, 80, 80, 80), fontSize: 15, fontWeight: FontWeight.w600),),)],
                      ), Row(
                        children: [Padding(padding: EdgeInsetsGeometry.only(top: 210, left: 190),
                        child: Text('Birth : 21/08/09', style: GoogleFonts.poppins(color: const Color.fromARGB(255, 80, 80, 80), fontSize: 15, fontWeight: FontWeight.w600),),)],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: const MyNavBar(2),
    );
  }
}
