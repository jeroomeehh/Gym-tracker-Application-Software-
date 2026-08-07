import 'package:flutter/material.dart';
import 'package:dotted_border/dotted_border.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({Key? key}) : super(key: key);

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage>
    with SingleTickerProviderStateMixin {
  // We’ll keep track of the selected month index
  final List<String> months = ['April', 'May', 'June', 'July', 'August'];
  int _selectedMonthIndex = 0;

  // For the “Week” dropdown, you can add more items like “Month”, “Year” etc.
  final List<String> _periods = ['Week', 'Month', 'Year'];
  String _selectedPeriod = 'Week';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        // Wrap everything in SingleChildScrollView if you want the whole page to scroll.
        child: SingleChildScrollView(
          child: Column(
            children: [
              // -----------------------
              // TOP AREA
              // -----------------------
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    const SizedBox(width: 8.0),
                    const CircleAvatar(
                      radius: 24,
                      backgroundImage: AssetImage(
                        'assets/images/user_avatar.png',
                      ),
                    ),
                    const SizedBox(width: 12.0),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Vanus Cheng',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          'United Kingdom',
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // -----------------------
              // MONTH SELECTOR
              // -----------------------
              SizedBox(
                height: 50,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: months.length,
                  itemBuilder: (context, index) {
                    final isSelected = _selectedMonthIndex == index;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedMonthIndex = index;
                        });
                      },
                      child: Container(
                        alignment: Alignment.center,
                        margin: EdgeInsets.only(
                          left: index == 0 ? 16 : 8,
                          right: index == months.length - 1 ? 16 : 8,
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.black : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          months[index],
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                            fontWeight:
                                isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              // -----------------------
              // STATISTICS & PERIOD
              // -----------------------
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 16.0,
                ),
                child: Row(
                  children: [
                    const Text(
                      'Statistics',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    // "Week" dropdown
                    DropdownButton<String>(
                      value: _selectedPeriod,
                      underline: const SizedBox(), // remove default underline
                      icon: const Icon(Icons.arrow_drop_down),
                      items:
                          _periods.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(
                                value,
                                style: const TextStyle(color: Colors.black),
                              ),
                            );
                          }).toList(),
                      onChanged: (newValue) {
                        setState(() {
                          _selectedPeriod = newValue ?? 'Week';
                        });
                      },
                    ),
                  ],
                ),
              ),

              // -----------------------
              // BAR CHART (STATIC EXAMPLE)
              // -----------------------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    _BarColumn(
                      dayLabel: 'Mon',
                      barHeight: 80,
                      barColor: Colors.green,
                    ),
                    _BarColumn(
                      dayLabel: 'Tue',
                      barHeight: 80,
                      barColor: Colors.red,
                    ),
                    _BarColumn(
                      dayLabel: 'Wen',
                      barHeight: 80,
                      barColor: Colors.green,
                    ),
                    _BarColumn(
                      dayLabel: 'Thu',
                      barHeight: 80,
                      barColor: Colors.blue,
                    ),
                    _BarColumn(
                      dayLabel: 'Fri',
                      barHeight: 80,
                      barColor: Colors.red,
                    ),
                    _BarColumn(
                      dayLabel: 'Sat',
                      barHeight: 80,
                      barColor: Colors.green,
                    ),
                    _BarColumn(
                      dayLabel: 'Sun',
                      barHeight: 80,
                      barColor: Colors.blue,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // -----------------------
              // DOTTED BOX WITH STATS
              // -----------------------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: DottedBorder(
                  borderType: BorderType.RRect,
                  radius: const Radius.circular(12),
                  dashPattern: const [6, 3],
                  color: Colors.grey,
                  strokeWidth: 2,
                  child: Container(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        _StatsRow(
                          iconColor: Colors.pink,
                          title: 'Training',
                          subtitle: '4.5 hours',
                        ),
                        const SizedBox(height: 16),
                        _StatsRow(
                          iconColor: Colors.green,
                          title: 'Steps',
                          subtitle: '24 km per week',
                        ),
                        const SizedBox(height: 16),
                        _StatsRow(
                          iconColor: Colors.orange,
                          title: 'Calories',
                          subtitle: '6215 calories burned',
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // -----------------------
              // FULL HISTORY TABLE
              // -----------------------
              // Example table with 3 columns: Workout, Count, Time
              // Add or adjust rows as needed.
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Todays Workout History',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),

                    DataTable(
                      columns: const [
                        DataColumn(label: Text('Workout')),
                        DataColumn(label: Text('Count')),
                        DataColumn(label: Text('Time')),
                      ],
                      rows: const [
                        DataRow(
                          cells: [
                            DataCell(Text('Running')),
                            DataCell(Text('0')),
                            DataCell(Text('0:00')),
                          ],
                        ),
                        DataRow(
                          cells: [
                            DataCell(Text('Push-ups')),
                            DataCell(Text('0')),
                            DataCell(Text('0:00')),
                          ],
                        ),
                        DataRow(
                          cells: [
                            DataCell(Text('Squats')),
                            DataCell(Text('0')),
                            DataCell(Text('0:00')),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------
// WIDGETS
// ---------------------------------------------------------------------

/// A simple widget for one bar in the bar chart.
class _BarColumn extends StatelessWidget {
  final String dayLabel;
  final double barHeight;
  final Color barColor;

  const _BarColumn({
    Key? key,
    required this.dayLabel,
    required this.barHeight,
    required this.barColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // The bar
        Container(
          width: 10,
          height: barHeight,
          decoration: BoxDecoration(
            color: barColor,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(height: 8),
        // The day label
        Text(dayLabel, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}

/// A single row in the dotted stats box.
class _StatsRow extends StatelessWidget {
  final Color iconColor;
  final String title;
  final String subtitle;

  const _StatsRow({
    Key? key,
    required this.iconColor,
    required this.title,
    required this.subtitle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Circle icon
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.fitness_center, // Replace with your desired icon
            color: iconColor,
            size: 18,
          ),
        ),
        const SizedBox(width: 16),
        // Texts
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      ],
    );
  }
}
