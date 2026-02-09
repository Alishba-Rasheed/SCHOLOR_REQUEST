import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'online_scholar_screen.dart';
import 'all_my_requests_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String user = "";
  String myId = "";

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      user = prefs.getString("user") ?? "";
      myId = prefs.getString("my_id") ?? "1";
    });
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        elevation: 1,
        title: const Text(
          "Home",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.normal,
          ),
        ),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: logout,
          ),
        ],
      ),

      // ================= DRAWER =================
      drawer: Drawer(
        child: Container(
          color: Colors.deepPurple,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              UserAccountsDrawerHeader(
                decoration: const BoxDecoration(color: Colors.deepPurple),
                accountName: Text(
                  user.isEmpty ? "Guest" : user,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                accountEmail: Text(
                  "ID: $myId",
                  style: const TextStyle(color: Colors.white70),
                ),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Text(
                    user.isEmpty ? "G" : user[0].toUpperCase(),
                    style: const TextStyle(
                      fontSize: 22,
                      color: Colors.deepPurple,
                    ),
                  ),
                ),
              ),

              _drawerItem(
                icon: Icons.school,
                title: "Online Scholar Request",
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OnlineScholarScreen(myId: myId),
                    ),
                  );
                },
              ),

              _drawerItem(
                icon: Icons.list_alt,
                title: "All My Requests",
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AllMyRequestsScreen(userId: myId),
                    ),
                  );
                },
              ),

              const Divider(color: Colors.white30),

              _drawerItem(
                icon: Icons.logout,
                title: "Logout",
                onTap: () {
                  Navigator.pop(context);
                  logout();
                },
              ),
            ],
          ),
        ),
      ),

      // ================= BODY =================
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // -------- INFO --------
            Text(
              "Logged in as\n$user\n\nID: $myId",
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.deepPurple,
                fontSize: 18,
                height: 1.5,
                fontWeight: FontWeight.normal,
              ),
            ),

            const SizedBox(height: 40),

            _homeButton(
              title: "Online Scholar Request",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OnlineScholarScreen(myId: myId),
                  ),
                );
              },
            ),

            const SizedBox(height: 18),

            _homeButton(
              title: "All My Requests",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AllMyRequestsScreen(userId: myId),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // ================= HOME BUTTON =================
  Widget _homeButton({
    required String title,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: 260,
      height: 52,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        onPressed: onTap,
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.normal,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  // ================= DRAWER ITEM =================
  Widget _drawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.normal,
        ),
      ),
      onTap: onTap,
    );
  }
}
