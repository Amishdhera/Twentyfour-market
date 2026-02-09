import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:twentyfour_barzra/screens/ProductDetailScreen.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  List<String> banners = [
    "assets/logo.png",
    "assets/logo.png",
    "assets/logo.png"
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ===================== TOP BAR ======================
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Icon(Icons.menu, color: Colors.black, size: 28),
            Spacer(),
            Icon(Icons.notifications_none, color: Colors.black, size: 28),
          ],
        ),
      ),

      // ===================== BODY =========================
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ==== Search Bar ====

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Search...",
                      prefixIcon: Icon(Icons.search, color: Colors.grey),
                      hintStyle: TextStyle(color: Colors.grey[600]),
                    ),
                  ),
                ),
              ),


            SizedBox(height: 20),

            // ==== Banner / Carousel ====
      CarouselSlider(
                items: banners.map((img) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset(
                      img,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  );
                }).toList(),
                options: CarouselOptions(
                  height: 180,
                  autoPlay: true,
                  viewportFraction: 1,
                  enlargeCenterPage: false,
                  onPageChanged: (index, reason) {
                    setState(() => currentIndex = index);
                  },
                ),
              ),

              // 🔵 SLIDER INDICATORS
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(banners.length, (index) {
                  return Container(
                    margin: EdgeInsets.all(4),
                    width: currentIndex == index ? 14 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: currentIndex == index
                          ? Colors.orange
                          : Colors.grey[400],
                      borderRadius: BorderRadius.circular(10),
                    ),
                  );
                }),
              ),

            SizedBox(height: 20),

            // ==== Categories ====
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _category("assets/watch.png", "Smart watches"),
                _category("assets/perfume.png", "perfumes"),
                _category("assets/case.png", "Mobile Case"),
                _category("assets/headphone.png", "Headphones"),
              ],
            ),

            SizedBox(height: 25),

            // ==== Special Title ====
            Text(
              "Special For You",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 15),

            // ==== 2 Cards ====
            Row(
              children: [
                Expanded(child: _productCard(context, "assets/logo.png")),
                SizedBox(width: 16),
                Expanded(child: _productCard(context, "assets/buds.png")),
              ],
            ),

            SizedBox(height: 20),
          ],
        ),
      ),

      // ===================== BOTTOM NAV ======================
      bottomNavigationBar: _customBottomBar(),
    );
  }

  // CATEGORY WIDGET
  Widget _category(String img, String title) {
    return Column(
      children: [
        CircleAvatar(
          radius: 32,
          backgroundColor: Colors.grey[200],
          backgroundImage: AssetImage(img),
        ),
        SizedBox(height: 6),
        Text(title, style: TextStyle(fontSize: 12)),
      ],
    );
  }

  // PRODUCT CARD
  Widget _productCard(BuildContext context, String img) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ProductDetailScreen()),
        );
      },
      child: Container(
        height: 230,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: Colors.grey[200],
        ),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                img,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
            Positioned(
              bottom: 10,
              left: 10,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(Icons.star, color: Colors.white, size: 16),
                    SizedBox(width: 3),
                    Text(
                      "4.5",
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ====================== CUSTOM BOTTOM NAVBAR ==========================
  Widget _customBottomBar() {
    return SizedBox(
      height: 95,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          CustomPaint(
            size: Size(double.infinity, 95),
            painter: BottomCurvePainter(),
          ),

          // Bottom Icons
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Icon(Icons.favorite_border, size: 32, color: Colors.black87),
                Icon(Icons.grid_view, size: 32, color: Colors.black87),
                SizedBox(width: 65), // center space
                Icon(
                  Icons.shopping_cart_outlined,
                  size: 32,
                  color: Colors.black87,
                ),
                Icon(Icons.person_outline, size: 32, color: Colors.black87),
              ],
            ),
          ),

          // Floating Home Button
          Positioned(
            top: -20,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                height: 70,
                width: 70,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Color(0xFFFFC371), Color(0xFFFF5F6D)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(Icons.home, color: Colors.white, size: 32),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ====================== CURVE PAINTER ==========================
class BottomCurvePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint p = Paint()
      ..color = Colors.red
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    Path path = Path();
    path.moveTo(0, 30);

    path.quadraticBezierTo(size.width * 0.25, 30, size.width * 0.40, 55);
    path.quadraticBezierTo(size.width * 0.50, 80, size.width * 0.60, 55);
    path.quadraticBezierTo(size.width * 0.75, 30, size.width, 30);

    canvas.drawPath(path, p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
// import 'package:flutter/material.dart';
// import 'package:carousel_slider/carousel_slider.dart';

// class HomePage extends StatefulWidget {
//   @override
//   _HomePageState createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   int currentIndex = 0;

//   List<String> banners = [
//     "assets/logo.png",
//     "assets/logo.png",
//     "assets/logo.png"
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,

//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [

//               // 🔍 SEARCH BAR
//               Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                 child: Container(
//                   height: 50,
//                   decoration: BoxDecoration(
//                     color: Colors.grey[200],
//                     borderRadius: BorderRadius.circular(14),
//                   ),
//                   child: TextField(
//                     decoration: InputDecoration(
//                       border: InputBorder.none,
//                       hintText: "Search...",
//                       prefixIcon: Icon(Icons.search, color: Colors.grey),
//                       hintStyle: TextStyle(color: Colors.grey[600]),
//                     ),
//                   ),
//                 ),
//               ),

//               // 🖼️ IMAGE SLIDER
//               CarouselSlider(
//                 items: banners.map((img) {
//                   return ClipRRect(
//                     borderRadius: BorderRadius.circular(14),
//                     child: Image.asset(
//                       img,
//                       fit: BoxFit.cover,
//                       width: double.infinity,
//                     ),
//                   );
//                 }).toList(),
//                 options: CarouselOptions(
//                   height: 180,
//                   autoPlay: true,
//                   viewportFraction: 1,
//                   enlargeCenterPage: false,
//                   onPageChanged: (index, reason) {
//                     setState(() => currentIndex = index);
//                   },
//                 ),
//               ),

//               // 🔵 SLIDER INDICATORS
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: List.generate(banners.length, (index) {
//                   return Container(
//                     margin: EdgeInsets.all(4),
//                     width: currentIndex == index ? 14 : 8,
//                     height: 8,
//                     decoration: BoxDecoration(
//                       color: currentIndex == index
//                           ? Colors.orange
//                           : Colors.grey[400],
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   );
//                 }),
//               ),

//               SizedBox(height: 20),

//               // CATEGORY TITLE
//               Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 16),
//                 child: Text(
//                   "Categories",
//                   style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),

//               SizedBox(height: 10),

//               // 🔘 CATEGORIES ITEMS
//               Container(
//                 height: 90,
//                 child: ListView(
//                   scrollDirection: Axis.horizontal,
//                   children: [
//                     categoryItem("Shoes", Icons.shopping_bag),
//                     categoryItem("Watch", Icons.watch),
//                     categoryItem("Mobile", Icons.phone_android),
//                     categoryItem("Laptop", Icons.computer),
//                     categoryItem("Fashion", Icons.style),
//                   ],
//                 ),
//               ),

//               SizedBox(height: 25),

//               // POPULAR PRODUCTS
//               Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 16),
//                 child: Text(
//                   "Popular Products",
//                   style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),

//               SizedBox(height: 15),

//               // 🛒 PRODUCT ITEMS GRID
//               Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 12),
//                 child: GridView.builder(
//                   shrinkWrap: true,
//                   physics: NeverScrollableScrollPhysics(),
//                   itemCount: 4,
//                   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2,
//                     childAspectRatio: 0.70,
//                     crossAxisSpacing: 12,
//                     mainAxisSpacing: 12,
//                   ),
//                   itemBuilder: (context, index) {
//                     return productCard();
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // CATEGORY UI
//   Widget categoryItem(String title, IconData icon) {
//     return Container(
//       width: 85,
//       margin: EdgeInsets.only(left: 16),
//       padding: EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(14),
//       ),
//       child: Column(
//         children: [
//           Icon(icon, size: 32, color: Colors.orange),
//           SizedBox(height: 6),
//           Text(title, style: TextStyle(fontSize: 13)),
//         ],
//       ),
//     );
//   }

//   // PRODUCT CARD
//   Widget productCard() {
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(16),
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.shade300,
//             blurRadius: 10,
//             spreadRadius: 2,
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           SizedBox(height: 10),
//           Image.asset("assets/watch.png", height: 110),

//           SizedBox(height: 5),
//           Text("Smart Apple Watch", style: TextStyle(fontWeight: FontWeight.bold)),

//           SizedBox(height: 5),
//           Text(
//             "\$520",
//             style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold),
//           ),

//           SizedBox(height: 10),

//           Container(
//             height: 38,
//             width: 120,
//             decoration: BoxDecoration(
//               color: Colors.orange,
//               borderRadius: BorderRadius.circular(12),
//             ),
//             alignment: Alignment.center,
//             child: Text(
//               "Add to Cart",
//               style: TextStyle(color: Colors.white),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
