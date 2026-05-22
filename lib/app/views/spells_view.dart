import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/favorite_controller.dart';
import '../controllers/spell_controller.dart';
import '../routes/app_pages.dart';

class SpellsView extends StatelessWidget {
  const SpellsView({super.key});

  @override
  Widget build(BuildContext context) {
    final spellController = Get.put(SpellController());
    final favoriteController =
        Get.find<FavoriteController>();

    return Scaffold(
      backgroundColor: const Color(0xff0F172A),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
        elevation: 10,

        onPressed: () =>
            Get.toNamed(Routes.favorites),

        icon: const Icon(Icons.favorite),

        label: const Text(
          "Favorites",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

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
                    Colors.deepPurple.shade700,
                    Colors.indigo.shade500,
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

                      const SizedBox(width: 16),

                      const Expanded(
                        child: Text(
                          "Magic Spells",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),

                      const Icon(
                        Icons.auto_fix_high,
                        color: Colors.amber,
                        size: 34,
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  /// SEARCH BAR
                  Container(
                    height: 55,

                    decoration: BoxDecoration(
                      color: Colors.white
                          .withOpacity(0.12),

                      borderRadius:
                          BorderRadius.circular(18),
                    ),

                    child: const TextField(
                      style: TextStyle(
                        color: Colors.white,
                      ),

                      decoration: InputDecoration(
                        border: InputBorder.none,

                        hintText:
                            "Search your favorite spell...",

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

            /// BODY
            Expanded(
              child: Obx(() {

                if (spellController.isLoading.value) {
                  return const Center(
                    child:
                        CircularProgressIndicator(),
                  );
                }

                return ListView.builder(
                  padding:
                      const EdgeInsets.fromLTRB(
                    22,
                    22,
                    22,
                    100,
                  ),

                  itemCount:
                      spellController.spells.length,

                  itemBuilder: (context, index) {

                    final spell =
                        spellController.spells[index];

                    return Container(
                      margin:
                          const EdgeInsets.only(
                        bottom: 18,
                      ),

                      padding:
                          const EdgeInsets.all(20),

                      decoration: BoxDecoration(
                        color:
                            const Color(0xff1E293B),

                        borderRadius:
                            BorderRadius.circular(28),

                        border: Border.all(
                          color: Colors.white10,
                        ),

                        boxShadow: [
                          BoxShadow(
                            color:
                                Colors.black.withOpacity(
                              0.25,
                            ),

                            blurRadius: 10,

                            offset:
                                const Offset(0, 6),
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
                              gradient:
                                  LinearGradient(
                                colors: [
                                  Colors.amber
                                      .shade700,
                                  Colors.orange
                                      .shade400,
                                ],
                              ),

                              borderRadius:
                                  BorderRadius
                                      .circular(20),
                            ),

                            child: const Icon(
                              Icons.auto_fix_high,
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
                                    fontSize: 20,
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
                                    fontSize: 14,

                                    color:
                                        Colors.white70,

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
                                        Colors.white10,

                                    borderRadius:
                                        BorderRadius
                                            .circular(
                                      30,
                                    ),
                                  ),

                                  child: const Text(
                                    "Magic Spell",

                                    style:
                                        TextStyle(
                                      color: Colors
                                          .white70,

                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          /// FAVORITE BUTTON
                          Obx(() {

                            final isFav =
                                favoriteController
                                    .favorites
                                    .any(
                              (item) =>
                                  item.name ==
                                  spell.name,
                            );

                            return IconButton(
                              onPressed: () {
                                favoriteController
                                    .toggleFavorite(
                                  spell,
                                );
                              },

                              icon: Icon(
                                isFav
                                    ? Icons.favorite
                                    : Icons
                                        .favorite_border,

                                color: isFav
                                    ? Colors
                                        .pinkAccent
                                    : Colors
                                        .white38,

                                size: 30,
                              ),
                            );
                          }),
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