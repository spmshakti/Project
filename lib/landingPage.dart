// import 'package:flutter/material.dart';
// import 'package:libralink/routes/mapping.dart';
// import 'responsive_wrapper.dart';
// class LandingPage extends StatelessWidget {
//   const LandingPage({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
      
//       body: Stack(
//         children: [
//           Positioned.fill(
//             child: Image.asset(
//               'assets/images/backgroundImg.png',
//               fit: BoxFit.fill,
//             ),
//           ),
//           Positioned(
//             top: MediaQuery.of(context).size.height * 0.08,
//             left: MediaQuery.of(context).size.width * 0.1,
//             child: Text(
//               'HOLA!',
//               style: TextStyle(
//                 letterSpacing: 2.0,
//                 fontSize: 0.13 * MediaQuery.of(context).size.width,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//           Positioned(
//             top: MediaQuery.of(context).size.height * 0.16,
//             left: MediaQuery.of(context).size.width * 0.1,
//             child: Text(
//               'We are here to make your\nlife easy ',
//               style: TextStyle(
//                 fontSize: 0.043 * MediaQuery.of(context).size.width,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//           Positioned(
//             top: MediaQuery.of(context).size.height * 0.62,
//             left: MediaQuery.of(context).size.width * 0.57,
//             child: Image.asset(
//               'assets/images/logo.png',
//               height: 0.13 * MediaQuery.of(context).size.width,
//               width: 0.15 * MediaQuery.of(context).size.width,
//             ),
//           ),
//           Positioned(
//             top: MediaQuery.of(context).size.height * 0.74,
//             left: MediaQuery.of(context).size.width * 0.16,
//             child: Container(
//               width: 0.70 * MediaQuery.of(context).size.width,
//               height: 0.07 * MediaQuery.of(context).size.height,
//               decoration: BoxDecoration(
//                 color: Color(0xFF1E293B),
//                 border: Border.all(color: Colors.white70),
//                 borderRadius: BorderRadius.circular(50),
//               ),
//               child: Material(
//                 color: Colors.transparent,
//                 child: InkWell(
//                   onTap: () {
//                     // Add your onPressed action here
//                     Navigator.pushNamed(context, MyRoutes.signinRoute);
//                   },
//                   borderRadius: BorderRadius.circular(20),
//                   child: Center(
//                     child: Text(
//                       'Sign In',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.w600,
//                         fontSize: 0.05 * MediaQuery.of(context).size.width,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           Positioned(
//             top: MediaQuery.of(context).size.height * 0.83,
//             left: MediaQuery.of(context).size.width * 0.16,
//             child: Container(
//               width: 0.70 * MediaQuery.of(context).size.width,
//               height: 0.07 * MediaQuery.of(context).size.height,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 border: Border.all(color: Colors.white70),
//                 borderRadius: BorderRadius.circular(50),
//               ),
//               child: Material(
//                 color: Colors.transparent,
//                 child: InkWell(
//                   onTap: () {
//                     // Add your onPressed action here
//                     Navigator.pushNamed(context, MyRoutes.signupRoute);
//                   },
//                   borderRadius: BorderRadius.circular(20),
//                   child: Center(
//                     child: Text(
//                       'Sign Up',
//                       style: TextStyle(
//                         color: Color(0xFF1E293B),
//                         fontSize: 0.05 * MediaQuery.of(context).size.width,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:libralink/routes/mapping.dart';
import 'dart:math'; // Imported for using min() and max()

class LandingPage extends StatelessWidget {
  const LandingPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions once to avoid repeated calls
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        // Use StackFit.expand to make children fill the screen
        fit: StackFit.expand,
        children: [
          // 1. Background Image
          Image.asset(
            'assets/images/backgroundImg.png',
            // BoxFit.cover is better for responsiveness; it covers the screen
            // without distorting the image's aspect ratio.
            fit: BoxFit.cover,
          ),

          // 2. Centered and Constrained Main Content
          Center(
            child: ConstrainedBox(
              // This is the key for laptop screens. It sets a max width
              // for your content so it doesn't stretch out too far.
              constraints: const BoxConstraints(maxWidth: 500),
              child: Padding(
                // Add horizontal padding for smaller screens
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  // Makes child widgets like buttons fill the available width
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Use Spacers for proportional vertical spacing
                    const Spacer(flex: 2),

                    // HOLA! Text
                    Text(
                      'HOLA!',
                      style: TextStyle(
                        letterSpacing: 2.0,
                        // Clamp the font size to prevent it from getting too large on big screens
                        fontSize: (screenWidth * 0.13).clamp(48.0, 90.0),
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.01),

                    // Subheading Text
                    Text(
                      'We are here to make your\nlife easy ',
                      style: TextStyle(
                        fontSize: (screenWidth * 0.043).clamp(18.0, 24.0),
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),

                    const Spacer(flex: 5),

                    // Logo
                    Align(
                      alignment: Alignment.center,
                      child: Image.asset(
                        'assets/images/logo.png',
                        height: (screenWidth * 0.13).clamp(50.0, 80.0),
                        width: (screenWidth * 0.15).clamp(60.0, 90.0),
                      ),
                    ),

                    const Spacer(flex: 1),

                    // Sign In Button (using a reusable helper method)
                    _buildAuthButton(
                      context: context,
                      label: 'Sign In',
                      backgroundColor: const Color(0xFF1E293B),
                      textColor: Colors.white,
                      onTap: () {
                        Navigator.pushNamed(context, MyRoutes.signinRoute);
                      },
                    ),

                    SizedBox(height: screenHeight * 0.025),

                    // Sign Up Button (using a reusable helper method)
                    _buildAuthButton(
                      context: context,
                      label: 'Sign Up',
                      backgroundColor: Colors.white,
                      textColor: const Color(0xFF1E293B),
                      onTap: () {
                        Navigator.pushNamed(context, MyRoutes.signupRoute);
                      },
                    ),

                    const Spacer(flex: 2),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// A private helper method to build the auth buttons, reducing code duplication.
  Widget _buildAuthButton({
    required BuildContext context,
    required String label,
    required Color backgroundColor,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      // Use max() to ensure the button has a reasonable minimum height
      height: max(50, screenHeight * 0.065),
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border.all(color: Colors.white70),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(50),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.w600,
                fontSize: (screenWidth * 0.05).clamp(16.0, 22.0),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
