import 'package:flutter/material.dart';
import 'package:food_delivery/pages/account_page.dart';
import 'package:food_delivery/pages/cart_page.dart';
import 'package:food_delivery/pages/favorite_page.dart';
// import 'package:food_delivery/pages/favorite_page.dart';
import 'package:food_delivery/pages/home_page.dart';

class BottomNavbarPage extends StatefulWidget {
  const BottomNavbarPage({super.key});
  
  @override
  State<BottomNavbarPage> createState() => _BottomNavbarState();
}

class _BottomNavbarState extends State<BottomNavbarPage> {
  int selectedIndex =0;
  void ontapped(int newIndex){
    setState(() {
      selectedIndex= newIndex;
    }); 
    
  }
    List<Widget>get bodyOptions => [HomePage(),
    FavoritePage(browseFood: (){setState(() {
        selectedIndex = 0;

      });
      }),CartPage(),
    AccountPage()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color(0xffF5F5F5),
      appBar: AppBar(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(24),
          ),
        ),
        foregroundColor: Colors.black,
        backgroundColor: Colors.transparent,
        title: const Text("Foodak",
        style: TextStyle(
          fontFamily: 'Roboto',
          fontWeight:FontWeight.w900,
          fontStyle: FontStyle.italic,
          letterSpacing: -0.5,
        ),
        ),
        
        centerTitle: true,
        
        elevation: 0,
        actions: [
          IconButton(
        icon: const Icon(
          Icons.search, 
          color: Colors.black,
          size: 26,
        ),
        onPressed: () {
          // هنا هتربط الإشعارات مستقبلاً
        },
      ),
      IconButton(
        icon: const Icon(
          Icons.notifications_none_rounded, 
          color: Colors.black,
          size: 26,
        ),
        onPressed: () {
          // هنا هتربط الإشعارات مستقبلاً
        },
      ),
      
      const SizedBox(width: 8),
    ],
      ),
      drawer:  Drawer(
        shadowColor: Colors.white,
        backgroundColor: Colors.white,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(accountName: Text("name",
            style: TextStyle(color: Color(0xFF2D2D2D),
            fontWeight: FontWeight.bold),
            ), 
            accountEmail: Text("name@gmail.com",
            style: TextStyle(color: Color(0xFF555555)),
            ),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person_rounded,size: 40,color: Colors.orange,),
            ),
            decoration: BoxDecoration(
              color: Colors.orange.shade100,
            ),
            ),
            ListTile(
              leading: const Icon(Icons.home_rounded,color: Colors.orange,size: 26,),
              title: const Text("Home",
              style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600,),
              ),
              onTap: (){},
            ),
            ListTile(
              leading: const Icon(Icons.favorite_rounded,color: Colors.orange,size: 26,),
              title: const Text("Favorite",
              style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600,),
              ),
              onTap: (){},
            )
          ],
        ),
      ),
      body: bodyOptions[selectedIndex],
      bottomNavigationBar:Container(
        margin: const EdgeInsets.only(left: 16, right: 16, bottom: 20),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black,
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ), 
        child:ClipRRect(
         borderRadius: BorderRadius.circular(30), 
        child:BottomNavigationBar(
        items:[BottomNavigationBarItem(icon: Icon(Icons.home,size: 28,),label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.favorite,size: 28,),label: "Favorite"),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_sharp,size: 28,),label: "Cart"),

        BottomNavigationBarItem(icon: Icon(Icons.person,size: 28,),label: "Account"),
        ],
        currentIndex:selectedIndex ,
        backgroundColor: Color(0xFF2D2D2D),
        selectedItemColor: const Color(0xFFFF6B22),
        unselectedItemColor: Colors.grey.shade400,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        onTap: ontapped,
      ),
      ),
      ),
    );
  }
}