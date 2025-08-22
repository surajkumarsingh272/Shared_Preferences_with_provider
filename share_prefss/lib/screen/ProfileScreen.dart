import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../Provider/Signup_provider.dart';


class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      Provider.of<Signup_provider>(context, listen: false).loadData();
    });
  }

  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<Signup_provider>(context);
    return Scaffold(
      backgroundColor:  Color(0xFFF1F3F8),
      appBar: AppBar(
        backgroundColor:  Color(0xFF7B1FA2),
        automaticallyImplyLeading: false,
        title: Text("My Profile",),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 30),
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 50, color: Color(0xFF7B1FA2)),
            ),
            SizedBox(height: 10),
            Text("Hello, ${provider.name}!",style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.black87)),
            Text(provider.email, style: TextStyle(fontSize: 14, color: Colors.grey[700])),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(2, 4)),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.person, color: Colors.deepPurple),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Username", style: TextStyle(fontSize: 13, color: Colors.grey[600])),
                              Text(provider.name, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                            ],
                          ),
                        ),
                        IconButton(icon: const Icon(Icons.edit, color: Colors.deepPurple), onPressed: () {}),
                      ],
                    ),
                    Divider(),

                    Row(
                      children: [
                        const Icon(Icons.email, color: Colors.deepPurple),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Email", style: TextStyle(fontSize: 13, color: Colors.grey[600])),
                              Text(provider.email, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                            ],
                          ),
                        ),
                        IconButton(icon: const Icon(Icons.settings, color: Colors.deepPurple), onPressed: () {}),
                      ],
                    ),
                    const Divider(),

                    Row(
                      children: [
                        const Icon(Icons.lock, color: Colors.deepPurple),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Change Password", style: TextStyle(fontSize: 13, color: Colors.grey[600])),
                              Text("", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.deepPurple),
                          onPressed: () {

                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 40),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: OutlinedButton.icon(
                icon: const Icon(Icons.logout, color: Colors.red),
                label: const Text("Logout", style: TextStyle(color: Colors.red)),
                style: OutlinedButton.styleFrom(
                  side:  BorderSide(color: Colors.red),
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                onPressed:() {
                  _showLogoutDialog();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure you want to log out?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          TextButton(
            onPressed: () async {
              var provider = Provider.of<Signup_provider>(context, listen: false);
              provider.logout(context);
            },
            child:  Text("Logout", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}