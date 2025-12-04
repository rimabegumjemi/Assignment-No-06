import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_62_a/ProfilePage.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F2FB),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color(0xFFB287C5),
        foregroundColor: Colors.white,
        // leading: Icon(Icons.home, color: Colors.amber),
        title: Text("HomePage"),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.settings)),
          IconButton(onPressed: () {}, icon: Icon(Icons.logout)),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xFFB287C5),
        onPressed: () {},
        child: Icon(Icons.add),
      ),

      drawer: NavigationDrawer(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text("Rima Begum Jemi"),
            accountEmail: Text("rimabegumjemi29@gmail.com"),
            decoration: BoxDecoration(color: Color(0xFFB287C5)),
            ),
          
          ListTile(
            onTap: () {},
            leading: Icon(Icons.home, color: Color(0xFF6E4A8E)),
            title: Text("Home", style: TextStyle(color: Color(0xFF6E4A8E))),
          ),

          ListTile(
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context){
                return Profilepage();
              },
              ),
              );
            },
            leading: Icon(Icons.person, color: Color(0xFF6E4A8E)),
            title: Text("Profile", style: TextStyle(color: Color(0xFF6E4A8E))),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(padding:const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              "Hello, Welcome To My Project!",
              textAlign: TextAlign.center,
              style: GoogleFonts.lobster(
                textStyle: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF9C7ABF),
                foregroundColor: Colors.white,
                fixedSize: Size(150, 40),
              ),
              child: Text("Click"),
            ),
            SizedBox(height: 20),
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                backgroundColor: Color(0xFF8269B9),
                foregroundColor: Colors.white,
                fixedSize: Size(150, 40),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: Text("Hello"),
            ),
            SizedBox(height: 20),

            OutlinedButton(onPressed: () {}, 
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: Color(0xFF6E4A8E), width: 2),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              foregroundColor: Color(0xFF6E4A8E),
             ),
            child: Text("OutlinedButton")),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                 Image.asset(
                   'assets/images/Flutter.jpg',
                   height: 400,
                   fit: BoxFit.cover,

                   
                 ),
                
              ],
            ),
          ],
        ),
      )
      ),
    );
  }
}