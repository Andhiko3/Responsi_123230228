import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/favorite_controller.dart';

class FavoriteSpellsView extends StatelessWidget {
  const FavoriteSpellsView({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteController =
        Get.find<FavoriteController>();

    return Scaffold(
      backgroundColor: const Color(0xff0F172A),

      body: SafeArea(
        child: Column(
          children: [

            /// HEADER
            Container(
              padding: const EdgeInsets.fromLTRB(
                22,
                20,
                22,
                30,
              ),

              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.pink.shade400,
                    Colors.redAccent.shade200,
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

                      /// BACK BUTTON
                      Container(
                        decoration: BoxDecoration(
                          color:
                              Colors.white.withOpacity(0.15),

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

                      const SizedBox(width: 16),

                      const Expanded(
                        child: Text(
                          "Favorite Spells",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),

                      const Icon(
                        Icons.favorite,
                        color: Colors.white,
                        size: 34,
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  /// DESCRIPTION
                  const Text(
                    "All magical spells you have saved in your favorite collection.",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            /// BODY
            Expanded(
              child: Obx(() {

                /// EMPTY STATE
                if (favoriteController
                    .favorites.isEmpty) {

                  return Center(
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,

                      children: [

                        Container(
                          width: 120,
                          height: 120,

                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white10,
                          ),

                          child: const Icon(
                            Icons.favorite_border,
                            size: 60,
                            color: Colors.white38,
                          ),
                        ),

                        const SizedBox(height: 24),

                        const Text(
                          "No Favorite Spells Yet",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight:
                                FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(height: 10),

                        const Text(
                          "Save your magical spells\nand they will appear here.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white54,
                            fontSize: 15,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                /// LIST SPELLS
                return ListView.builder(
                  padding:
                      const EdgeInsets.fromLTRB(
                    22,
                    22,
                    22,
                    30,
                  ),

                  itemCount:
                      favoriteController
                          .favorites.length,

                  itemBuilder: (context, index) {

                    final spell =
                        favoriteController
                            .favorites[index];

                    return Container(
                      margin:
                          const EdgeInsets.only(
                        bottom: 18,
                      ),

                      padding:
                          const EdgeInsets.all(20),

                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.pink.shade400,
                            Colors.redAccent.shade200,
                          ],
                        ),

                        borderRadius:
                            BorderRadius.circular(
                          28,
                        ),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.pink
                                .withOpacity(0.3),

                            blurRadius: 15,

                            offset:
                                const Offset(0, 8),
                          ),
                        ],
                      ),

                      child: Row(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [

                          /// ICON
                          Container(
                            width: 65,
                            height: 65,

                            decoration: BoxDecoration(
                              color:
                                  Colors.white24,

                              borderRadius:
                                  BorderRadius
                                      .circular(20),
                            ),

                            child: const Icon(
                              Icons.auto_awesome,
                              color: Colors.white,
                              size: 34,
                            ),
                          ),

                          const SizedBox(width: 18),

                          /// TEXT
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,

                              children: [

                                Text(
                                  spell.name,

                                  style:
                                      const TextStyle(
                                    fontSize: 22,
                                    fontWeight:
                                        FontWeight
                                            .bold,

                                    color:
                                        Colors.white,
                                  ),
                                ),

                                const SizedBox(
                                  height: 10,
                                ),

                                Text(
                                  spell.use,

                                  maxLines: 3,

                                  overflow:
                                      TextOverflow
                                          .ellipsis,

                                  style:
                                      const TextStyle(
                                    color:
                                        Colors.white70,

                                    fontSize: 14,

                                    height: 1.5,
                                  ),
                                ),

                                const SizedBox(
                                  height: 14,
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
                                    color:
                                        Colors.white24,

                                    borderRadius:
                                        BorderRadius
                                            .circular(
                                      30,
                                    ),
                                  ),

                                  child: const Text(
                                    "Saved Spell",

                                    style:
                                        TextStyle(
                                      color:
                                          Colors.white,

                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          /// DELETE BUTTON
                          Container(
                            decoration: BoxDecoration(
                              color:
                                  Colors.white24,

                              borderRadius:
                                  BorderRadius
                                      .circular(16),
                            ),

                            child: IconButton(
                              onPressed: () {
                                favoriteController
                                    .removeFavorite(
                                  spell,
                                );
                              },

                              icon: const Icon(
                                Icons.delete,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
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