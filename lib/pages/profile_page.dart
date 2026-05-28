import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final bool isNightMode;

  const ProfilePage({
    super.key,
    required this.isNightMode,
  });

  @override
  Widget build(BuildContext context) {
    // Dynamically adjust colors matching your theme configuration
    final textColor = isNightMode ? Colors.white : Colors.black;
    final cardBgColor = isNightMode ? const Color(0xFF2C2C2C) : Colors.white;
    final dividerColor = isNightMode ? Colors.grey.shade700 : Colors.grey.shade300;
    
    return Stack(
      children: [
        /// CONTENT 
        SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      
                      /// TITLE
                      Text(
                        "Profile",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                      
                      const SizedBox(height: 40),

                      /// AVATAR
                      Center(
                        child: Container(
                          width: 130,
                          height: 130,
                          decoration: BoxDecoration(
                            color: cardBgColor,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.person_outline,
                            size: 75,
                            color: Colors.blue.shade400,
                          ),
                        ),
                      ),

                      const SizedBox(height: 50),

                      /// PROFILE DETAILS LIST
                      Container(
                        decoration: BoxDecoration(
                          border: Border(
                            top: BorderSide(color: dividerColor),
                            bottom: BorderSide(color: dividerColor),
                          ),
                        ),
                        child: Column(
                          children: [
                            _buildProfileItem(
                              icon: Icons.person_outline,
                              value: "Rafly Ratunuman",
                              textColor: textColor,
                              dividerColor: dividerColor,
                            ),
                            _buildProfileItem(
                              icon: Icons.phone_android_outlined,
                              value: "1462000096",
                              textColor: textColor,
                              dividerColor: dividerColor,
                            ),
                            _buildProfileItem(
                              icon: Icons.email_outlined,
                              value: "raflyratunuman@yahoo.com",
                              textColor: textColor,
                              dividerColor: dividerColor,
                            ),
                            _buildProfileItem(
                              icon: Icons.location_on_outlined,
                              value: "Surabaya",
                              textColor: textColor,
                              dividerColor: dividerColor,
                            ),
                            _buildProfileItem(
                              icon: Icons.camera_alt_outlined,
                              value: "@rafly_ratu",
                              textColor: textColor,
                              dividerColor: null,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              /// LOGOUT BUTTON 
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 2,
                    ),
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/');
                    },
                    icon: const Icon(Icons.logout),
                    label: const Text(
                      "Sign Out",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProfileItem({
    required IconData? icon,
    required String value,
    required Color textColor,
    required Color? dividerColor,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      decoration: BoxDecoration(
        border: dividerColor != null
            ? Border(bottom: BorderSide(color: dividerColor))
            : null,
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            alignment: Alignment.centerLeft,
            child: icon != null
                ? Icon(icon, color: Colors.blue.shade400, size: 28)
                : const SizedBox.shrink(),
          ),
          const SizedBox(width: 12),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}