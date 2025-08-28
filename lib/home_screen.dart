import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:libralink/DB-models/account.dart';
import 'package:libralink/books%20model/issuedBookHomePage.dart';
import 'package:libralink/routes/mapping.dart';
import 'package:libralink/widgets/homepagebook.dart';
import 'package:libralink/profile.dart' as profile;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final myController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  User? CurrentUser;

  @override
  void initState() {
    super.initState();
    CurrentUser = _auth.currentUser;
  }

  @override
  void dispose() {
    myController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (CurrentUser == null) {
      return const Scaffold(body: Center(child: Text("User not logged in")));
    }

    final Stream<QuerySnapshot> userStream = FirebaseFirestore.instance
        .collection("user")
        .doc(CurrentUser?.uid)
        .collection('Account')
        .snapshots();

    final Stream<DocumentSnapshot> _documentStream = FirebaseFirestore.instance
        .collection('user')
        .doc(CurrentUser?.uid)
        .snapshots();

    return StreamBuilder<QuerySnapshot>(
        stream: userStream,
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.hasError) {
            return const Scaffold(body: Center(child: Text('Something went wrong')));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
                body: Center(child: CircularProgressIndicator(color: Colors.blueAccent)));
          }

          // YOUR ORIGINAL DATA PROCESSING LOGIC - UNCHANGED
          final List storedocs = [];
          snapshot.data!.docs.map((DocumentSnapshot document) {
            Map a = document.data()! as Map<String, dynamic>;
            storedocs.add(a);
          }).toList();

          List<Account> booksinUser = [];
          for (int j = 0; j < storedocs.length; j++) {
            booksinUser.add(Account(
                bookId: storedocs[j]['book_id'],
                issuedDate: storedocs[j]['issued_date'],
                returndate: storedocs[j]['returndate'],
                isReturned: storedocs[j]['isReturned'],
                title: storedocs[j]['title'],
                author: storedocs[j]['author'],
                fineAmount: storedocs[j]['fine_amount'],
                isPaid: storedocs[j]['isPaid']));
          }

          // This new layout uses a Column and Expanded to prevent freezing.
          return Scaffold(
            body: Column(
              children: [
                // Part 1: All the non-scrolling content at the top.
                _buildHeader(context, _documentStream, myController, CurrentUser),
                _buildFeaturesSection(context),
                _buildDeadlinesHeader(context),

                // Part 2: The scrollable book list that fills the remaining space.
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: MyListViewBuilder(booklist: booksinUser),
                  ),
                ),
              ],
            ),
          );
        });
  }
}


// --- HELPER WIDGETS FOR A CLEANER LAYOUT ---

/// Builds the top header with the background image and user info.
Widget _buildHeader(BuildContext context, Stream<DocumentSnapshot> stream,
    TextEditingController controller, User? user) {
  return Container(
    width: double.infinity,
    decoration: const BoxDecoration(
      image: DecorationImage(
        image: AssetImage("assets/images/bgimg.png"),
        fit: BoxFit.cover,
      ),
    ),
    child: SafeArea(
      bottom: false, // No safe area padding at the bottom of the header
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, MyRoutes.profileRoute),
                  child: Image.asset('assets/images/Group 34.png', width: 40),
                ),
                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, MyRoutes.notifRoute),
                  child: Image.asset('assets/images/Vector.png', width: 28),
                ),
              ],
            ),
            const SizedBox(height: 10),
            StreamBuilder<DocumentSnapshot>(
              stream: stream,
              builder: (context, snapshot) {
                if (!snapshot.hasData || !snapshot.data!.exists) {
                  return const Text("Welcome!", style: TextStyle(color: Colors.white, fontSize: 24));
                }
                var userData = snapshot.data!.data() as Map<String, dynamic>;
                String username = userData["username"] ?? user?.email ?? "User";
                return Text(
                  "WELCOME 🤚\n$username",
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w400, color: Colors.white),
                );
              },
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                      border: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(10.0)),
                      filled: true,
                      hintText: 'Search',
                      prefixIcon: const Icon(Icons.search),
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: () {},
                  child: Image.asset('assets/images/Group 37.png', width: 40),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

/// Builds the features section.
Widget _buildFeaturesSection(BuildContext context) {
  return Container(
    padding: const EdgeInsets.all(20),
    decoration: const BoxDecoration(
      color: Color.fromARGB(255, 119, 145, 208),
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(30),
        bottomRight: Radius.circular(30),
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Features', style: TextStyle(fontSize: 22, color: Colors.white, fontWeight: FontWeight.bold)),
        const SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildFeatureIcon(context, 'assets/images/book.png', 'Issued\nBooks', () => Navigator.pushNamed(context, "/issued_book.dart")),
            _buildFeatureIcon(context, 'assets/images/locateBook.png', 'Locate\nBooks', () {}),
            _buildFeatureIcon(context, 'assets/images/libdues.png', 'Library\nDues', () => Navigator.pushNamed(context, "/duesScreen.dart")),
            _buildFeatureIcon(context, null, 'Add\nBooks', () => Navigator.pushNamed(context, MyRoutes.addbooks), iconData: Icons.add_circle_outlined),
          ],
        ),
      ],
    ),
  );
}

/// Helper for the feature icons.
Widget _buildFeatureIcon(BuildContext context, String? asset, String label, VoidCallback onTap, {IconData? iconData}) {
  return InkWell(
    onTap: onTap,
    child: Column(
      children: [
        SizedBox(
          height: 45,
          width: 45,
          child: (iconData != null)
              ? Icon(iconData, size: 42, color: const Color.fromARGB(178, 32, 39, 78))
              : Image.asset(asset!),
        ),
        const SizedBox(height: 5),
        Text(label, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white)),
      ],
    ),
  );
}

/// Builds the "Deadlines" title row.
Widget _buildDeadlinesHeader(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
    child: Row(
      children: [
        const Text('Deadlines', style: TextStyle(fontSize: 15)),
        const SizedBox(width: 10),
        Expanded(child: Image.asset('assets/images/line.png')),
      ],
    ),
  );
}
