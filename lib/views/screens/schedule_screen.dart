import 'package:flutter/material.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({Key? key}) : super(key: key);

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  int selectedTimeIndex = 0;

  final List<String> timeSlots = [
    '6am',
    '7am',
    '8am',
    '9am',
    '10am',
    '11am',
    '12pm',
    '1pm',
    '2pm',
    '3pm',
    '4pm',
    '5pm',
    '6pm',
    '7pm',
    '8pm',
    '9pm',
    '10pm',
    '11pm',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Schedule'), centerTitle: true),
      body: Column(
        children: [
          const SizedBox(height: 10),

          // Horizontal time slots
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(timeSlots.length, (index) {
                final isSelected = index == selectedTimeIndex;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6.0),
                  child: ChoiceChip(
                    label: Text(timeSlots[index]),
                    selected: isSelected,
                    selectedColor: Colors.black,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                    ),
                    onSelected: (_) {
                      setState(() {
                        selectedTimeIndex = index;
                      });
                    },
                  ),
                );
              }),
            ),
          ),

          const SizedBox(height: 16),

          // Meal cards section
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildMealSection(
                    title: "Breakfast",
                    prepTime: "6:00 AM - 8:30 AM",
                    serveTime: "8:30 AM - 10:00 AM",
                    eventName: "N/A",
                  ),
                  _buildMealSection(
                    title: "Lunch",
                    prepTime: "10:00 AM - 12:30 PM",
                    serveTime: "12:30 PM - 2:30 PM",
                    eventName: "Event Name 1",
                  ),
                  _buildMealSection(
                    title: "Dinner",
                    prepTime: "5:00 PM - 7:30 PM",
                    serveTime: "7:30 PM - 10:00 PM",
                    eventName: "Event Name 2",
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMealSection({
    required String title,
    required String prepTime,
    required String serveTime,
    required String eventName,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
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
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildInfoColumn("Preparation Time", prepTime),
                  _buildInfoColumn("Serve Time", serveTime),
                ],
              ),
              const SizedBox(height: 8),
              _buildInfoColumn("Event Name", eventName),
              const SizedBox(height: 8),
              const Divider(),
              const SizedBox(height: 8),
              _buildStaffRows(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoColumn(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, color: Colors.grey)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildStaffRows() {
    // Mock data
    final staffList = List.generate(6, (index) => "Rajeev Singh");

    return Column(
      children: staffList.map((name) {
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.green[50],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "₹3.45/hour",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              Text(name),
              const Text("Head Chef", style: TextStyle(color: Colors.grey)),
            ],
          ),
        );
      }).toList(),
    );
  }
}
