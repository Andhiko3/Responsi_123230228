import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/house_controller.dart';

class HousesView extends StatelessWidget {
  const HousesView({super.key});

  @override
  Widget build(BuildContext context) {
    final houseController = Get.find<HouseController>();

    return Scaffold(
      backgroundColor: const Color(0xff0F172A),

      body: SafeArea(
        child: Column(
          children: [

            /// HEADER
            Container(
              padding: const EdgeInsets.fromLTRB(
                20,
                20,
                20,
                30,
              ),

              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.deepPurple.shade700,
                    Colors.indigo.shade600,
                  ],
                ),

                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(35),
                  bottomRight: Radius.circular(35),
                ),
              ),

              child: Column(
                children: [

                  /// TOP BAR
                  Row(
                    children: [

                      Container(
                        decoration: BoxDecoration(
                          color:
                              Colors.white.withOpacity(0.12),
                          borderRadius:
                              BorderRadius.circular(14),
                        ),

                        child: IconButton(
                          onPressed: () => Get.back(),
                          icon: const Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                          ),
                        ),
                      ),

                      const SizedBox(width: 14),

                      const Expanded(
                        child: Text(
                          "Wizard Houses",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),

                      const Icon(
                        Icons.shield_moon,
                        color: Colors.amber,
                        size: 34,
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  /// DESCRIPTION
                  const Text(
                    "Choose your magical house and begin your journey at Hogwarts.",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),

            /// BODY
            Expanded(
              child: Obx(() {

                if (houseController.isLoading.value) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(22),
                  itemCount:
                      houseController.houses.length,

                  itemBuilder: (context, index) {

                    final house =
                        houseController.houses[index];

                    return Obx(() {

                      final selected =
                          houseController
                                  .selectedHouse.value ==
                              house.house;

                      return GestureDetector(
                        onTap: () {
                          houseController
                              .selectHouse(house);
                        },

                        child: AnimatedContainer(
                          duration:
                              const Duration(seconds: 3),

                          margin:
                              const EdgeInsets.only(bottom: 20),

                          padding:
                              const EdgeInsets.all(22),

                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius.circular(30),

                            gradient: LinearGradient(
                              colors: selected
                                  ? [
                                      Colors.amber.shade700,
                                      Colors.orange.shade400,
                                    ]
                                  : [
                                      const Color(0xff1E293B),
                                      const Color(0xff111827),
                                    ],
                            ),

                            border: Border.all(
                              color: selected
                                  ? Colors.amber
                                  : Colors.white12,
                              width: 1.5,
                            ),

                            boxShadow: [
                              BoxShadow(
                                color: selected
                                    ? Colors.amber
                                        .withOpacity(0.3)
                                    : Colors.black26,
                                blurRadius: 15,
                                offset:
                                    const Offset(0, 8),
                              ),
                            ],
                          ),

                          child: Row(
                            children: [

                              /// EMOJI
                              Container(
                                width: 75,
                                height: 75,

                                decoration: BoxDecoration(
                                  color: Colors.white
                                      .withOpacity(0.12),

                                  borderRadius:
                                      BorderRadius.circular(
                                    22,
                                  ),
                                ),

                                child: Center(
                                  child: Text(
                                    house.emoji,
                                    style:
                                        const TextStyle(
                                      fontSize: 40,
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(width: 20),

                              /// TEXT
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment
                                          .start,

                                  children: [

                                    Text(
                                      house.house,
                                      style:
                                          TextStyle(
                                        fontSize: 24,
                                        fontWeight:
                                            FontWeight
                                                .bold,

                                        color: selected
                                            ? Colors.black
                                            : Colors
                                                .white,
                                      ),
                                    ),

                                    const SizedBox(
                                      height: 8,
                                    ),

                                    Text(
                                      "Founder: ${house.founder}",
                                      style:
                                          TextStyle(
                                        fontSize: 15,

                                        color: selected
                                            ? Colors.black87
                                            : Colors
                                                .white70,
                                      ),
                                    ),

                                    const SizedBox(
                                      height: 12,
                                    ),

                                    Container(
                                      padding:
                                          const EdgeInsets
                                              .symmetric(
                                        horizontal: 14,
                                        vertical: 6,
                                      ),

                                      decoration:
                                          BoxDecoration(
                                        color: selected
                                            ? Colors
                                                .black12
                                            : Colors
                                                .white10,

                                        borderRadius:
                                            BorderRadius
                                                .circular(
                                          30,
                                        ),
                                      ),

                                      child: Text(
                                        selected
                                            ? "Selected"
                                            : "Tap to choose",

                                        style:
                                            TextStyle(
                                          color: selected
                                              ? Colors
                                                  .black
                                              : Colors
                                                  .white70,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              /// CHECK ICON
                              Icon(
                                selected
                                    ? Icons.check_circle
                                    : Icons.circle_outlined,

                                size: 32,

                                color: selected
                                    ? Colors.green
                                    : Colors.white38,
                              ),
                            ],
                          ),
                        ),
                      );
                    });
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}