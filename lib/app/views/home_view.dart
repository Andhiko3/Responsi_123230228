import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../routes/app_pages.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();

    return Scaffold(
      backgroundColor: const Color(0xff0F172A),

      body: SafeArea(
        child: Column(
          children: [

            /// TOP HEADER
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 20,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.deepPurple.shade700,
                    Colors.deepPurple.shade400,
                  ],
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(35),
                  bottomRight: Radius.circular(35),
                ),
              ),

              child: Column(
                children: [

                  /// HEADER ROW
                  Row(
                    children: [

                      /// AVATAR
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.auto_awesome,
                          color: Colors.amber,
                          size: 32,
                        ),
                      ),

                      const SizedBox(width: 16),

                      /// TEXT
                      Expanded(
                        child: Obx(
                          () => Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [

                              const Text(
                                "Welcome Back 👋",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),

                              const SizedBox(height: 4),

                              Text(
                                authController
                                        .username.value.isEmpty
                                    ? "Wizard"
                                    : authController.username.value,
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      /// LOGOUT
                      Container(
                        decoration: BoxDecoration(
                          color:
                              Colors.white.withOpacity(0.12),
                          borderRadius:
                              BorderRadius.circular(14),
                        ),
                        child: IconButton(
                          onPressed:
                              authController.logout,
                          icon: const Icon(
                            Icons.logout,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  /// SEARCH BAR
                  Container(
                    height: 55,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.12),
                      borderRadius:
                          BorderRadius.circular(18),
                    ),
                    child: const TextField(
                      style:
                          TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText:
                            "Search spells or houses...",
                        hintStyle: TextStyle(
                          color: Colors.white54,
                        ),
                        prefixIcon: Icon(
                          Icons.search,
                          color: Colors.white70,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// CONTENT
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    const Text(
                      "Explore Categories",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      "Choose your magical experience",
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 28),

                    /// GRID MENU
                    Expanded(
                      child: GridView(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 22,
                          crossAxisSpacing: 22,
                          childAspectRatio: 0.9,
                        ),

                        children: [

                          /// SPELLS
                          _buildMenuCard(
                            title: "Spells",
                            subtitle:
                                "Discover magic spells",
                            icon: Icons.auto_fix_high,
                            color: Colors.deepPurple,
                            onTap: () => Get.toNamed(
                              Routes.spells,
                            ),
                          ),

                          /// HOUSES
                          _buildMenuCard(
                            title: "Houses",
                            subtitle:
                                "Choose your house",
                            icon: Icons.shield_moon,
                            color: Colors.orange,
                            onTap: () => Get.toNamed(
                              Routes.houses,
                            ),
                          ),

                          /// PROFILE
                          _buildMenuCard(
                            title: "Profile",
                            subtitle:
                                "See your wizard profile",
                            icon: Icons.person,
                            color: Colors.teal,
                            onTap: () => Get.toNamed(
                              Routes.profile,
                            ),
                          ),

                          /// EXTRA CARD
                          _buildMenuCard(
                            title: "Favorites",
                            subtitle:
                                "Your saved magic",
                            icon: Icons.favorite,
                            color: Colors.pink,
                            onTap: () {},
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(28),
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.all(22),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: LinearGradient(
            colors: [
              color.withOpacity(0.9),
              color.withOpacity(0.6),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),

          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.35),
              blurRadius: 15,
              offset: const Offset(0, 10),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius:
                    BorderRadius.circular(18),
              ),

              child: Icon(
                icon,
                color: Colors.white,
                size: 34,
              ),
            ),

            const Spacer(),

            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              subtitle,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}