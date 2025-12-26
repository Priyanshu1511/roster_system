import 'package:flutter/material.dart';
import 'api_service.dart';

class RosterScreen extends StatefulWidget {
  const RosterScreen({super.key});

  @override
  State<RosterScreen> createState() => _RosterScreenState();
}

class _RosterScreenState extends State<RosterScreen> {
  List<dynamic> rosterData = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadRoster();
  }

  void loadRoster() async {
    final data = await ApiService.getFullRoster();
    debugPrint("ROSTER DATA: $data");
    setState(() {
      rosterData = data;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Full Roster")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : rosterData.isEmpty
              ? const Center(
                  child: Text(
                    "No roster data available",
                    style: TextStyle(fontSize: 18),
                  ),
                )
              : ListView.builder(
                  itemCount: rosterData.length,
                  itemBuilder: (context, index) {
                    final item = rosterData[index];
                    return Card(
                      margin: const EdgeInsets.all(8),
                      child: ListTile(
                        leading: const Icon(Icons.person),
                        title: Text(item['user']['name']),
                        subtitle: Text(
                          "Shift: ${item['shift']['name']} "
                          "(${item['shift']['start_time']} - ${item['shift']['end_time']})",
                        ),
                        trailing: Text(item['date']),
                      ),
                    );
                  },
                ),
    );
  }
}
