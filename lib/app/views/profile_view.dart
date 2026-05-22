import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../controllers/house_controller.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    final houseController = Get.find<HouseController>();

    return Scaffold(
      backgroundColor: const Color(0xff0F172A),

      body: SafeArea(
        child: Obx(() {

          final username =
              authController.username.value.isEmpty
                  ? "Wizard"
                  : authController.username.value;

          final firstChar =
              username.substring(0, 1).toUpperCase();

          final selectedHouse =
              houseController.selectedHouse.value
                      .isEmpty
                  ? "No House Selected"
                  : houseController.selectedHouse.value;

          final selectedFounder =
              houseController.selectedFounder.value
                      .isEmpty
                  ? "-"
                  : houseController.selectedFounder.value;

          final selectedEmoji =
              houseController.selectedEmoji.value
                      .isEmpty
                  ? "✨"
                  : houseController.selectedEmoji.value;

          return Column(
            children: [

              /// HEADER
              Container(
                width: double.infinity,

                padding: const EdgeInsets.fromLTRB(
                  22,
                  20,
                  22,
                  40,
                ),

                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.deepPurple.shade700,
                      Colors.indigo.shade500,
                    ],
                  ),

                  borderRadius:
                      const BorderRadius.only(
                    bottomLeft: Radius.circular(40),
                    bottomRight: Radius.circular(40),
                  ),
                ),

                child: Column(
                  children: [

                    /// TOP BAR
                    Row(
                      children: [

                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white
                                .withOpacity(0.15),

                            borderRadius:
                                BorderRadius.circular(
                              14,
                            ),
                          ),

                          child: IconButton(
                            onPressed: () =>
                                Get.back(),

                            icon: const Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                            ),
                          ),
                        ),

                        const SizedBox(width: 16),

                        const Expanded(
                          child: Text(
                            "Wizard Profile",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight:
                                  FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),

                        const Icon(
                          Icons.person,
                          color: Colors.amber,
                          size: 34,
                        ),
                      ],
                    ),

                    const SizedBox(height: 35),

                    /// AVATAR
                    Container(
                      width: 120,
                      height: 120,

                      decoration: BoxDecoration(
                        shape: BoxShape.circle,

                        gradient: LinearGradient(
                          colors: [
                            Colors.amber.shade700,
                            Colors.orange.shade400,
                          ],
                        ),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.amber
                                .withOpacity(0.4),

                            blurRadius: 20,
                            spreadRadius: 4,
                          ),
                        ],
                      ),

                      child: Center(
                        child: Text(
                          firstChar,

                          style: const TextStyle(
                            fontSize: 52,
                            fontWeight:
                                FontWeight.bold,

                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    /// USERNAME
                    Text(
                      username,

                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight:
                            FontWeight.bold,

                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// BADGE
                    Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 8,
                      ),

                      decoration: BoxDecoration(
                        color:
                            Colors.white.withOpacity(
                          0.12,
                        ),

                        borderRadius:
                            BorderRadius.circular(30),
                      ),

                      child: const Text(
                        "Harry Potter Explorer",

                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              /// BODY
              Expanded(
                child: SingleChildScrollView(
                  padding:
                      const EdgeInsets.all(22),

                  child: Column(
                    children: [

                      /// HOUSE CARD
                      Container(
                        width: double.infinity,

                        padding:
                            const EdgeInsets.all(24),

                        decoration: BoxDecoration(
                          color:
                              const Color(0xff1E293B),

                          borderRadius:
                              BorderRadius.circular(
                            30,
                          ),

                          border: Border.all(
                            color: Colors.white10,
                          ),
                        ),

                        child: Column(
                          children: [

                            const Text(
                              "Your House",

                              style: TextStyle(
                                color:
                                    Colors.white60,

                                fontSize: 15,
                              ),
                            ),

                            const SizedBox(
                              height: 18,
                            ),

                            Text(
                              selectedEmoji,

                              style: const TextStyle(
                                fontSize: 65,
                              ),
                            ),

                            const SizedBox(
                              height: 10,
                            ),

                            Text(
                              selectedHouse,

                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight:
                                    FontWeight.bold,

                                color:
                                    Colors.amber,
                              ),
                            ),

                            const SizedBox(
                              height: 10,
                            ),

                            Text(
                              "Founder: $selectedFounder",

                              style: const TextStyle(
                                color:
                                    Colors.white70,

                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 28),

                      /// LOGOUT BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 58,

                        child: ElevatedButton.icon(
                          style:
                              ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.redAccent,

                            foregroundColor:
                                Colors.white,

                            elevation: 10,

                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius
                                      .circular(20),
                            ),
                          ),

                          onPressed:
                              authController.logout,

                          icon: const Icon(
                            Icons.logout,
                          ),

                          label: const Text(
                            "Logout",

                            style: TextStyle(
                              fontSize: 17,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}