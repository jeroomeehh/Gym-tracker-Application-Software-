import 'package:flutter/material.dart';
import 'package:gym_mobile_app/pages/pushups_description.dart';
import 'package:gym_mobile_app/pages/running_description.dart';
import 'squats_description.dart';
import 'history.dart';

class WorkoutSelectionPage extends StatefulWidget {
  const WorkoutSelectionPage({Key? key}) : super(key: key);

  @override
  State<WorkoutSelectionPage> createState() => _WorkoutSelectionPageState();
}

class _WorkoutSelectionPageState extends State<WorkoutSelectionPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  /// Helper method to build a workout card.
  /// Now includes an [onTap] callback for click action.
  Widget _buildWorkoutCard({
    required String imagePath,
    required String title,
    required String subTitle,
    required String difficulty,
    required double progress,
    required Color difficultyColor,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.0),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: Row(
          children: [
            // Workout image
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.asset(
                imagePath,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            // Workout info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    subTitle,
                    style: TextStyle(color: Colors.grey[700], fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  // Progress indicator
                  LinearProgressIndicator(
                    value: progress, // 0.0 -> 1.0
                    minHeight: 6,
                    backgroundColor: Colors.grey[300],
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Colors.green,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            // Difficulty label
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: difficultyColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                difficulty,
                style: TextStyle(
                  color: difficultyColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Example workouts for each tab
  final List<Map<String, dynamic>> _popularWorkouts = [
    {
      'imagePath': 'assets/images/squats.png',
      'title': 'Squats',
      'subTitle': '40 Squats a day',
      'difficulty': 'Beginner',
      'progress': 0.95,
      'color': Colors.orange,
    },
    {
      'imagePath': 'assets/images/running.png',
      'title': 'Running',
      'subTitle': '2km a day',
      'difficulty': 'Beginner',
      'progress': 0.65,
      'color': Colors.orange,
    },
    {
      'imagePath': 'assets/images/pushups.png',
      'title': 'Push-ups',
      'subTitle': '100 Push up a day',
      'difficulty': 'Intermediate',
      'progress': 0.40,
      'color': Colors.blue,
    },
  ];

  final List<Map<String, dynamic>> _beginnerWorkouts = [
    {
      'imagePath': 'assets/images/squats.png',
      'title': 'Squats',
      'subTitle': '200 Squats a day',
      'difficulty': 'Beginner',
      'progress': 0.25,
      'color': Colors.orange,
    },
    {
      'imagePath': 'assets/images/running.png',
      'title': 'Running',
      'subTitle': '2km a day',
      'difficulty': 'Beginner',
      'progress': 0.65,
      'color': Colors.orange,
    },
  ];

  final List<Map<String, dynamic>> _intermediateWorkouts = [
    {
      'imagePath': 'assets/images/pushups.png',
      'title': 'Push-ups',
      'subTitle': '100 Push up a day',
      'difficulty': 'Intermediate',
      'progress': 0.70,
      'color': Colors.blue,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Optionally remove the AppBar to match the design’s minimal top bar
      // appBar: AppBar(title: const Text('Workout Selection')),
      body: SafeArea(
        child: Column(
          children: [
            // Top section with user avatar and location
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  // User avatar
                  const CircleAvatar(
                    radius: 24,
                    backgroundImage: AssetImage(
                      'assets/images/user_avatar.png',
                    ),
                  ),
                  const SizedBox(width: 12),
                  // User name and location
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
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.history),
                    onPressed: () {
                      // Navigate to the WorkoutSelectionPage
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HistoryPage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            // Title: "Let's do it! Workout"
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Let's do it!",
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      fontFamily: "bayon",
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Workout",
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      fontFamily: "bayon",
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Tab bar for Popular, Beginner, Intermediate
            TabBar(
              controller: _tabController,
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.black,
              labelStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              tabs: const [
                Tab(text: 'Popular'),
                Tab(text: 'Beginner'),
                Tab(text: 'Intermediate'),
              ],
            ),

            // Tab bar views for each list
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  // Popular
                  ListView.builder(
                    itemCount: _popularWorkouts.length,
                    itemBuilder: (context, index) {
                      final workout = _popularWorkouts[index];
                      return _buildWorkoutCard(
                        imagePath: workout['imagePath'],
                        title: workout['title'],
                        subTitle: workout['subTitle'],
                        difficulty: workout['difficulty'],
                        progress: workout['progress'],
                        difficultyColor: workout['color'],
                        onTap: () {
                          debugPrint('Tapped: ${workout['title']}');
                          if (workout['title'] == 'Squats') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SquatsDetailPage(),
                              ),
                            );
                          } else if (workout['title'] == 'Running') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const RunningDetailPage(),
                              ),
                            );
                          } else if (workout['title'] == 'Push-ups') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const PushUpsDetailPage(),
                              ),
                            );
                          } else {
                            // Handle other workouts or provide a default page
                          }
                        },
                      );
                    },
                  ),
                  // Beginner
                  ListView.builder(
                    itemCount: _beginnerWorkouts.length,
                    itemBuilder: (context, index) {
                      final workout = _beginnerWorkouts[index];
                      return _buildWorkoutCard(
                        imagePath: workout['imagePath'],
                        title: workout['title'],
                        subTitle: workout['subTitle'],
                        difficulty: workout['difficulty'],
                        progress: workout['progress'],
                        difficultyColor: workout['color'],
                        onTap: () {
                          debugPrint('Tapped: ${workout['title']}');
                          if (workout['title'] == 'Squats') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SquatsDetailPage(),
                              ),
                            );
                          } else if (workout['title'] == 'Running') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const RunningDetailPage(),
                              ),
                            );
                          } else if (workout['title'] == 'Push-ups') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const PushUpsDetailPage(),
                              ),
                            );
                          } else {
                            // Handle other workouts or provide a default page
                          }
                          ;
                        },
                      );
                    },
                  ),
                  // Intermediate
                  ListView.builder(
                    itemCount: _intermediateWorkouts.length,
                    itemBuilder: (context, index) {
                      final workout = _intermediateWorkouts[index];
                      return _buildWorkoutCard(
                        imagePath: workout['imagePath'],
                        title: workout['title'],
                        subTitle: workout['subTitle'],
                        difficulty: workout['difficulty'],
                        progress: workout['progress'],
                        difficultyColor: workout['color'],
                        onTap: () {
                          debugPrint('Tapped: ${workout['title']}');
                          if (workout['title'] == 'Squats') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SquatsDetailPage(),
                              ),
                            );
                          } else if (workout['title'] == 'Running') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const RunningDetailPage(),
                              ),
                            );
                          } else if (workout['title'] == 'Push-ups') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const PushUpsDetailPage(),
                              ),
                            );
                          } else {
                            // Handle other workouts or provide a default page
                          }
                          ;
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
