import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kccs_learning_app/providers/user_controller.dart';
import 'package:kccs_learning_app/screens/aboutus_page.dart';

import '../../models/user_model.dart';
import '../../providers/auth_controller.dart';
import '../auth/log_in_screen.dart';
import '../progress_report_page.dart';

class ProfileTabPage extends StatefulWidget {
  const ProfileTabPage({super.key});

  @override
  State<ProfileTabPage> createState() => _ProfileTabPageState();
}

class _ProfileTabPageState extends State<ProfileTabPage> {
  final AuthController authController = Get.find<AuthController>();
  final UserController userController = Get.find<UserController>();

  @override
  void initState() {
    super.initState();
    final user = authController.firebaseUser.value;
    if (user != null) {
      userController.fetchUser(user.userId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final user = userController.userData.value;

      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          foregroundColor:  Colors.black38,
          title: Text(
            "Profile",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black38),
          ),
        ),

        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [

              SizedBox(
                height: 20,
              ),
          
              if (user == null)
                _buildLoggedOutHeader(context)
              else
                _buildLoggedInHeader(user),
          
              const SizedBox(height: 32),
          
              // _buildCardTile(
              //   icon: Icons.bar_chart,
              //   title: "Progress Report",
              //   onTap: () {},
              // ),
              // _buildCardTile(
              //   icon: Icons.settings,
              //   title: "App Settings",
              //   onTap: () {
              //   Navigator.push(
              //                     context,
              //                     MaterialPageRoute(
              //                       builder: (_) => ProgressReportPage()
              //                     ),
              //                   );
              //                   },
              // ),
              _buildCardTile(
                icon: Icons.info_outline,
                title: "About",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => AboutUsPage()
                    ),
                  );
                },
              ),
              if (user != null)
                _buildCardTile(
                  icon: Icons.logout,
                  title: "Logout",
                  iconColor: Colors.white,
                  textColor: Colors.white,
                  onTap: () {
                    authController.logout();
                    userController.clearUser();
                  },
                ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildLoggedOutHeader(BuildContext context) {
    return Center(
      child: Column(
        children: [
          const Icon(Icons.person_outline, size: 80, color: Colors.grey),
          const SizedBox(height: 16),
          const Text("You're not logged in", style: TextStyle(fontSize: 18, color: Colors.white)),
          const SizedBox(height: 16),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () => Get.to(() => const LoginPage()),
            child: const Text("Login / Sign Up",style: TextStyle(color: Colors.white),),
          ),
        ],
      ),
    );
  }

  Widget _buildLoggedInHeader(AppUser user) {
    return Column(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundColor: Colors.grey,
          child: Image.asset('assets/images/profile.png')
        ),
        const SizedBox(height: 16),
        Text(user.name, style: const TextStyle(fontSize: 18, color: Colors.black87)),
        const SizedBox(height: 8),
        Text(user.email, style: const TextStyle(color: Colors.black45)),
      ],
    );
  }

  Widget _buildCardTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color iconColor = Colors.white,
    Color textColor = Colors.white,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
       color: Colors.red.shade400,
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Icon(icon, color: iconColor),
        title: Text(
          title,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 16, color: textColor.withOpacity(0.7)),
        onTap: onTap,
      ),
    );
  }
}
