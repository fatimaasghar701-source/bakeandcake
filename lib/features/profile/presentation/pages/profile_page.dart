import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../auth/presentation/pages/login_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    // final primaryColor = AppTheme.primaryColor;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. TOP PURPLE SECTION (Header)
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 250,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: AppTheme.primaryColor, // Purple color from design
                    borderRadius: BorderRadius.vertical(bottom: Radius.circular(50)),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        top: 40,
                        left: 20,
                        child: IconButton(
                          icon: const Icon(Icons.menu, color: Colors.white),
                          onPressed: () {},
                        ),
                      ),
                      // Decorative elements placeholders
                      Positioned(top: 60, right: 30, child: Opacity(opacity: 0.1, child: Icon(Icons.circle, size: 80, color: Colors.white))),
                      Positioned(top: 140, left: 30, child: Opacity(opacity: 0.1, child: Icon(Icons.close, size: 40, color: Colors.white))),
                    ],
                  ),
                ),
                // Profile Avatar Positioned halfway
                Positioned(
                  bottom: -50,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                      child: const CircleAvatar(
                        radius: 65,
                        backgroundColor: AppTheme.primaryColor,
                        child: Icon(Icons.person, size: 80, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 65),
            
            // 2. NAME & LOCATION
            Text(
              user?.displayName ?? "Fatima",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text("Wprofile", style: TextStyle(color: Colors.grey)),
                SizedBox(width: 5),
                Icon(Icons.location_on, size: 14, color: Colors.grey),
                Text("Pakistan", style: TextStyle(color: Colors.grey)),
              ],
            ),
            
            const SizedBox(height: 25),
            
            // 3. STATS (Likes, Followers, Following)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStat("20.7K", "Likes"),
                _buildStat("3.6K", "Followers"),
                _buildStat("1.2K", "Following"),
              ],
            ),
            
            const SizedBox(height: 30),
            
            // 4. ACTION BUTTONS
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.edit, size: 18),
                  label: const Text("Edit profile info"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                    elevation: 0,
                  ),
                ),
                const SizedBox(width: 15),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.share_outlined, color: Colors.black54),
                    onPressed: () {},
                  ),
                )
              ],
            ),
            
            const SizedBox(height: 40),
            
            // 5. MENU LIST (Purple list like the drawer in image)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFC493FB).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  children: [
                    _buildMenuItem(Icons.person_outline, "Profile", () {}),
                    _buildMenuItem(Icons.notifications_none, "Notifications", () {}),
                    _buildMenuItem(Icons.bar_chart, "Statistics", () {}),
                    _buildMenuItem(Icons.settings_outlined, "Settings", () {}),
                    _buildMenuItem(Icons.help_outline, "Help & Support", () {}),
                    _buildMenuItem(Icons.logout, "Log out", () async {
                      await FirebaseAuth.instance.signOut();
                      if (context.mounted) {
                        Navigator.of(context, rootNavigator: true).pushReplacement(
                          MaterialPageRoute(builder: (context) => const LoginScreen()),
                        );
                      }
                    }, isLast: true),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
      ],
    );
  }

  Widget _buildMenuItem(IconData icon, String title, VoidCallback onTap, {bool isLast = false}) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: Colors.black87),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
          trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.black54),
          onTap: onTap,
        ),
        if (!isLast) const Divider(height: 1, indent: 60, endIndent: 20),
      ],
    );
  }
}
