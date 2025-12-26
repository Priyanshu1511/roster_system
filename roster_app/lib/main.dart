import 'package:flutter/material.dart';
import 'api_service.dart';
import 'roster_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Roster App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const TodayShiftScreen(),
    );
  }
}

class TodayShiftScreen extends StatefulWidget {
  const TodayShiftScreen({super.key});

  @override
  State<TodayShiftScreen> createState() => _TodayShiftScreenState();
}

class _TodayShiftScreenState extends State<TodayShiftScreen> {
  Map<String, dynamic>? shiftData;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadShift();
  }

  void loadShift() async {
    final data = await ApiService.getTodayShift(1); // TEMP user_id = 1
    setState(() {
      shiftData = data;
      loading = false;
    });
  }

  void showSwapDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Swap Request"),
        content: const Text(
          "Swap request feature will be enabled soon.\n\n"
          "You will be able to request shift swaps with other users.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Today's Shift"),
        actions: [
          IconButton(
            icon: const Icon(Icons.list_alt),
            tooltip: "View Full Roster",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const RosterScreen(),
                ),
              );
            },
          )
        ],
      ),
      body: Center(
        child: loading
            ? const CircularProgressIndicator()
            : shiftData == null
                ? const Text(
                    "No shift today",
                    style: TextStyle(fontSize: 18),
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "User: ${shiftData!['user']['name']}",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Chip(
                        label: Text(
                          "Shift ${shiftData!['shift']['name']}",
                          style: const TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Colors.blue,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Time: ${shiftData!['shift']['start_time']} - "
                        "${shiftData!['shift']['end_time']}",
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "Date: ${shiftData!['date']}",
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 30),

                      /// 🔹 BUTTON 1: FULL ROSTER
                      ElevatedButton.icon(
                        icon: const Icon(Icons.calendar_month),
                        label: const Text("View Full Roster"),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const RosterScreen(),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 12),

                      /// 🔹 BUTTON 2: SWAP REQUEST (NEW)
                      OutlinedButton.icon(
                        icon: const Icon(Icons.swap_horiz),
                        label: const Text("Request Shift Swap"),
                        onPressed: showSwapDialog,
                      ),
                    ],
                  ),
      ),
    );
  }
}
