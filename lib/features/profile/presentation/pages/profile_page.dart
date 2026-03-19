import 'package:flutter/material.dart';

import '../widgets/profile_header_card.dart';
import '../widgets/profile_menu_tile.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Saya'),
        elevation: 0,
      ),

      body: ListView(
        padding: const EdgeInsets.all(24),

        children: [

          /// HEADER
          const ProfileHeaderCard(
            name: "Admin D4TI",
            email: "admin.d4ti@vokasi.edu",
          ),

          const SizedBox(height: 32),

          /// MENU
          ProfileMenuTile(
            icon: Icons.settings,
            title: "Pengaturan Akun",
            onTap: () {},
          ),

          ProfileMenuTile(
            icon: Icons.security,
            title: "Keamanan & Privasi",
            onTap: () {},
          ),

          ProfileMenuTile(
            icon: Icons.help_outline,
            title: "Pusat Bantuan",
            onTap: () {},
          ),

          const SizedBox(height: 30),

          /// LOGOUT BUTTON
          SizedBox(
            width: double.infinity,

            child: ElevatedButton.icon(
              onPressed: () {

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Fitur Logout belum tersedia"),
                  ),
                );

              },

              icon: const Icon(Icons.logout),

              label: const Text("Keluar"),

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,

                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                ),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}