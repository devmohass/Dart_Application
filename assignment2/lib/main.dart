import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.deepPurple,
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 150,
                  backgroundImage: AssetImage('images/chicken2.jpg'),
                ),
                const SizedBox(height: 10),
                Text(
                  'Enjoy your\n Food',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 50),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF6A1B9A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 90,
                          vertical: 25,
                        ),
                      ),
                      onPressed: () {
                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(
                        //     builder: (context) => const PostCard(),
                        //   ),
                        // );
                      },
                      child: const Text(
                        'Get started',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// class PostCard extends StatelessWidget {
//   const PostCard({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Post Card",
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//             fontSize: 20,
//           ),
//         ),
//         backgroundColor: Colors.blue,
//         iconTheme: const IconThemeData(
//           color: Colors.white, // change arrow color
//           size: 20, // optional: change size
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(10.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // profile section
//             Row(
//               children: [
//                 const CircleAvatar(
//                   radius: 25,
//                   backgroundImage: AssetImage('images/kevin.jpeg'),
//                 ),
//                 const SizedBox(width: 10),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: const [
//                     Text(
//                       'Mohamed Hassan Ali',
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),
//                     Text('5 mins ago'),
//                   ],
//                 ),
//                 const Spacer(),
//                 const Icon(Icons.more_vert),
//               ],
//             ),
//             const SizedBox(height: 10),

//             ClipRRect(
//               borderRadius: BorderRadius.zero,
//               child: Image.asset(
//                 'images/kevin.jpeg',
//                 width: double.infinity,
//                 fit: BoxFit.cover,
//               ),
//             ),

//             Container(
//               width: double.infinity,
//               color: Colors.white,
//               padding: const EdgeInsets.symmetric(vertical: 10),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: const [
//                   Row(
//                     children: [
//                       Icon(Icons.thumb_up_alt_outlined),
//                       SizedBox(width: 5),
//                       Text('Like'),
//                     ],
//                   ),
//                   Row(
//                     children: [
//                       Icon(Icons.comment_outlined),
//                       SizedBox(width: 5),
//                       Text('Comment'),
//                     ],
//                   ),
//                   Row(
//                     children: [
//                       Icon(Icons.share_outlined),
//                       SizedBox(width: 5),
//                       Text('Share'),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
