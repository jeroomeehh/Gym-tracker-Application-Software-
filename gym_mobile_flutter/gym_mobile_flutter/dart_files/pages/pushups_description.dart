import 'package:flutter/material.dart';

class PushUpsDetailPage extends StatelessWidget {
  const PushUpsDetailPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // // Bottom navigation bar with three icons
      // bottomNavigationBar: BottomAppBar(
      //   height: 60,
      //   color: Colors.white,
      //   elevation: 4.0,
      //   shape: const CircularNotchedRectangle(),
      //   notchMargin: 6.0,
      //   child: Row(
      //     mainAxisAlignment: MainAxisAlignment.spaceAround,
      //     children: [
      //       IconButton(
      //         icon: const Icon(Icons.history_outlined),
      //         onPressed: () {
      //           // TODO: Navigate to Home
      //         },
      //       ),
      //       IconButton(
      //         icon: const Icon(Icons.home_outlined),
      //         onPressed: () {
      //           // TODO: Favorite action
      //         },
      //       ),
      //       IconButton(
      //         icon: const Icon(Icons.undo),
      //         onPressed: () {
      //           // TODO: Navigate to Profile
      //         },
      //       ),
      //     ],
      //   ),
      // ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top row: back button + user info
                Row(
                  children: [
                    // Back button
                    // IconButton(
                    //   icon: const Icon(Icons.arrow_back_ios),
                    //   onPressed: () {
                    //     Navigator.pop(context);
                    //   },
                    // ),
                    // const SizedBox(width: 8),

                    // User avatar
                    const CircleAvatar(
                      radius: 24,
                      backgroundImage: AssetImage(
                        'assets/images/user_avatar.png',
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Name + Location
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Vanus Cheng',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'United Kingdom',
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Main workout image with time/kcal overlay
                Stack(
                  children: [
                    // Workout image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16.0),
                      child: Image.asset(
                        'assets/images/pushups.png',
                        height: 330,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    // Time & Burn overlay at bottom-left
                    Positioned(
                      bottom: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: const [
                            Icon(
                              Icons.timer_outlined,
                              color: Colors.white,
                              size: 16,
                            ),
                            SizedBox(width: 4),
                            Text(
                              '20 min',
                              style: TextStyle(color: Colors.white),
                            ),
                            SizedBox(width: 16),
                            Icon(
                              Icons.local_fire_department_outlined,
                              color: Colors.white,
                              size: 16,
                            ),
                            SizedBox(width: 4),
                            Text(
                              '95 kcal',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Workout Title
                const Text(
                  'Pushups',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 16),

                // Workout Description
                const Text(
                  'Push-ups build upper-body strength by engaging chest, '
                  'shoulders, and triceps. Begin in a plank position with hands '
                  'shoulder-width apart. Maintain a straight spine as you lower '
                  'your chest toward the floor, then press back up, keeping entire '
                  'core tight throughout.',
                  style: TextStyle(fontSize: 16, height: 1.5),
                ),

                const SizedBox(height: 24),

                // "Let's Workout" button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // TODO: Start the workout
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFEFE3C4), // Button color
                      foregroundColor: Colors.black, // Text color
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Let's Workout",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.normal,
                        fontFamily: "impact",
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
