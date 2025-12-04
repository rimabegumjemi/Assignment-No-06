import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_62_a/HomePage.dart'; 

class Profilepage extends StatelessWidget {
  const Profilepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F2FB),

      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color(0xFFB287C5),
        foregroundColor: Colors.white,
        title: Text("Profile"),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.settings)),
          IconButton(onPressed: () {}, icon: Icon(Icons.logout)),
        ],
      ),

      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text("Rima Begum Jemi"),
              accountEmail: Text("rimabegumjemi29@gmail.com"),
              decoration: BoxDecoration(color: Color(0xFFB287C5)),
              currentAccountPicture: CircleAvatar(
                backgroundImage: AssetImage("assets/images/flutter.jpg"),
              ),
            ),

            ListTile(
              leading: Icon(Icons.home, color: Color(0xFF6E4A8E)),
              title: Text("Home", style: TextStyle(color: Color(0xFF6E4A8E))),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => HomePage()),
                );
              },
            ),

            ListTile(
              leading: Icon(Icons.person, color: Color(0xFF6E4A8E)),
              title: Text("Profile", style: TextStyle(color: Color(0xFF6E4A8E))),
              onTap: () {
                Navigator.pop(context); // just close drawer
              },
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xFFB287C5),
        onPressed: () {},
        child: Icon(Icons.add),
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Profile Image
              Container(
                height: 150,
                width: 150,
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(shape: BoxShape.circle),
                child: Image.asset(
                  "assets/images/flutter.jpg",
                  fit: BoxFit.cover,
                ),
              ),

              SizedBox(height: 15),

              // Name
              Text(
                "Rima Begum Jemi",
                style: GoogleFonts.lobster(
                  textStyle: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6E4A8E),
                  ),
                ),
              ),

              SizedBox(height: 20),

              // Card with simple welcome text
              Card(
                color: Color(0xFFE5D7F0),
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(
                    "Welcome To My Profile",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF6E4A8E),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),

              SizedBox(height: 20),

              // Update Button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF9C7ABF),
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onPressed: () {},
                child: Text(
                  "Update",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
