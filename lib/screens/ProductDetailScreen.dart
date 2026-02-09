// import 'package:flutter/material.dart';
// import 'package:twentyfour_barzra/screens/CartScreen.dart';

// class ProductDetailScreen extends StatefulWidget {
//   const ProductDetailScreen({super.key});

//   @override
//   State<ProductDetailScreen> createState() => _ProductDetailScreenState();
// }

// class _ProductDetailScreenState extends State<ProductDetailScreen> {
//   int quantity = 1;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,

//       body: SafeArea(
//         child: Column(
//           children: [
//             // ------------------ TOP BAR ------------------
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: const [
//                   Icon(Icons.arrow_back_ios, size: 22),
//                   Row(
//                     children: [
//                       Icon(Icons.share, size: 22),
//                       SizedBox(width: 18),
//                       Icon(Icons.favorite_border, size: 24),
//                     ],
//                   ),
//                 ],
//               ),
//             ),

//             // ------------------ PRODUCT IMAGE ------------------
//             SizedBox(
//               height: 260,
//               width: double.infinity,
//               child: Image.asset("assets/logo.png", fit: BoxFit.cover),
//             ),

//             const SizedBox(height: 10),
//             const Icon(Icons.more_horiz),

//             Expanded(
//               child: SingleChildScrollView(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 18,
//                     vertical: 10,
//                   ),

//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // --------- Title ---------
//                       const Text(
//                         "Smart Apple Watches",
//                         style: TextStyle(
//                           fontSize: 22,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),

//                       const SizedBox(height: 10),

//                       // --------- Price + Seller ---------
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           const Text(
//                             "\$520.00",
//                             style: TextStyle(
//                               fontSize: 22,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           const Text.rich(
//                             TextSpan(
//                               text: "Seller: ",
//                               style: TextStyle(fontWeight: FontWeight.w500),
//                               children: [
//                                 TextSpan(
//                                   text: "Tariqulislam",
//                                   style: TextStyle(fontWeight: FontWeight.bold),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),

//                       const SizedBox(height: 8),

//                       // -------- Rating --------
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 12,
//                           vertical: 5,
//                         ),
//                         decoration: BoxDecoration(
//                           color: Colors.red.shade400,
//                           borderRadius: BorderRadius.circular(20),
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: const [
//                             Icon(Icons.star, color: Colors.white, size: 18),
//                             SizedBox(width: 5),
//                             Text(
//                               "4.5",
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),

//                       const SizedBox(height: 20),

//                       // -------------- Color title --------------
//                       const Text(
//                         "Color",
//                         style: TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 10),

//                       // -------------- Color options --------------
//                       Row(
//                         children: [
//                           _colorCircle(Colors.brown.shade200),
//                           _colorCircle(Colors.black),
//                           _colorCircle(Colors.blue.shade900),
//                           _colorCircle(Colors.red),
//                         ],
//                       ),

//                       const SizedBox(height: 20),

//                       // ------------ Description / Specification / Reviews ------------
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           _tabButton("Description", true),
//                           _tabButton("Specification", false),
//                           _tabButton("Reviews", false),
//                         ],
//                       ),

//                       const SizedBox(height: 14),

//                       const Text(
//                         "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
//                         "Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. "
//                         "Ut enim ad minim veniam...",
//                         style: TextStyle(color: Colors.grey, height: 1.4),
//                       ),

//                       const SizedBox(height: 140),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),

//       // ------------------ BOTTOM ADD TO CART ------------------
// bottomSheet: Container(
//   padding: const EdgeInsets.only(bottom: 10, left: 20, right: 20),
//   color: Colors.white,
//   child: Container(
//     height: 80,
//     decoration: BoxDecoration(
//       color: Colors.black,
//       borderRadius: BorderRadius.circular(50),
//       boxShadow: [
//         BoxShadow(
//           color: Colors.black.withOpacity(0.3),
//           blurRadius: 10,
//           offset: const Offset(0, 5),
//         ),
//       ],
//     ),
//     child: Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [

//         // ==================== QUANTITY BOX ====================
//         Container(
//           height: 50,
//           width: 130,
//           margin: const EdgeInsets.only(left: 15),
//           decoration: BoxDecoration(
//             color: Colors.black,
//             borderRadius: BorderRadius.circular(30),
//             border: Border.all(color: Colors.white, width: 1),
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               GestureDetector(
//                 onTap: () {
//                   if (quantity > 1) setState(() => quantity--);
//                 },
//                 child: const Text(
//                   "-",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 22,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//               Text(
//                 "$quantity",
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               GestureDetector(
//                 onTap: () => setState(() => quantity++),
//                 child: const Text(
//                   "+",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 22,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),

//         // ==================== ADD TO CART BUTTON ====================
//         GestureDetector(
//           onTap: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (_) => CartScreen()),
//             );
//           },
//           child: Container(
//             height: 50,
//             padding: const EdgeInsets.symmetric(horizontal: 30),
//             margin: const EdgeInsets.only(right: 15),
//             decoration: BoxDecoration(
//               color: Colors.orange.shade400,
//               borderRadius: BorderRadius.circular(30),
//             ),
//             alignment: Alignment.center,
//             child: const Text(
//               "Add to cart",
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 17,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//         ),
//       ],
//     ),
//   ),
// )

//     );
//   }

//   // ---------------- Helper Widgets ----------------

//   Widget _colorCircle(Color color) {
//     return Container(
//       margin: const EdgeInsets.only(right: 15),
//       width: 35,
//       height: 35,
//       decoration: BoxDecoration(color: color, shape: BoxShape.circle),
//     );
//   }

//   Widget _tabButton(String text, bool active) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       decoration: BoxDecoration(
//         color: active ? Colors.orange.shade400 : Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: Colors.orange.shade400),
//       ),
//       child: Text(
//         text,
//         style: TextStyle(
//           fontWeight: FontWeight.bold,
//           color: active ? Colors.white : Colors.black,
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:twentyfour_barzra/screens/CartScreen.dart';
import 'package:twentyfour_barzra/screens/ImageZoomView.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [
            // ------------------ TOP BAR ------------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Icon(Icons.arrow_back_ios, size: 22),
                  Row(
                    children: [
                      Icon(Icons.share, size: 22),
                      SizedBox(width: 18),
                      Icon(Icons.favorite_border, size: 24),
                    ],
                  ),
                ],
              ),
            ),

            // ------------------ PRODUCT IMAGE (ZOOM ON CLICK) ------------------
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ImageZoomView(imagePath: "assets/logo.png"),
                  ),
                );
              },
              child: SizedBox(
                height: 260,
                width: double.infinity,
                child: Image.asset("assets/logo.png", fit: BoxFit.cover),
              ),
            ),

            const SizedBox(height: 10),
            const Icon(Icons.more_horiz),

            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // --------- Title ---------
                      const Text(
                        "Smart Apple Watches",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // --------- Price + Seller ---------
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            "\$520.00",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text.rich(
                            TextSpan(
                              text: "Seller: ",
                              style: TextStyle(fontWeight: FontWeight.w500),
                              children: [
                                TextSpan(
                                  text: "Tariqulislam",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      // -------- Rating --------
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red.shade400,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.star, color: Colors.white, size: 18),
                            SizedBox(width: 5),
                            Text(
                              "4.5",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      // -------------- Color title --------------
                      const Text(
                        "Color",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),

                      // -------------- Color options --------------
                      Row(
                        children: [
                          _colorCircle(Colors.brown.shade200),
                          _colorCircle(Colors.black),
                          _colorCircle(Colors.blue.shade900),
                          _colorCircle(Colors.red),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // ------------ Description / Specification / Reviews ------------
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _tabButton("Description", true),
                          _tabButton("Specification", false),
                          _tabButton("Reviews", false),
                        ],
                      ),

                      const SizedBox(height: 14),

                      const Text(
                        "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                        "Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. "
                        "Ut enim ad minim veniam...",
                        style: TextStyle(color: Colors.grey, height: 1.4),
                      ),

                      const SizedBox(height: 140),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      // ------------------ BOTTOM ADD TO CART ------------------
      bottomSheet: Container(
        padding: const EdgeInsets.only(bottom: 10, left: 20, right: 20),
        color: Colors.white,
        child: Container(
          height: 80,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(50),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              // ==================== QUANTITY BOX ====================
              Container(
                height: 50,
                width: 130,
                margin: const EdgeInsets.only(left: 15),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.white, width: 1),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    GestureDetector(
                      onTap: () {
                        if (quantity > 1) setState(() => quantity--);
                      },
                      child: const Text(
                        "-",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      "$quantity",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => setState(() => quantity++),
                      child: const Text(
                        "+",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ==================== ADD TO CART BUTTON ====================
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => CartScreen()),
                  );
                },
                child: Container(
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  margin: const EdgeInsets.only(right: 15),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade400,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    "Add to cart",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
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

  // ---------------- Helper Widgets ----------------

  Widget _colorCircle(Color color) {
    return Container(
      margin: const EdgeInsets.only(right: 15),
      width: 35,
      height: 35,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  Widget _tabButton(String text, bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: active ? Colors.orange.shade400 : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.orange.shade400),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: active ? Colors.white : Colors.black,
        ),
      ),
    );
  }
}
