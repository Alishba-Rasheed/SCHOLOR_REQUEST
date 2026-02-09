import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AllMyRequestsScreen extends StatefulWidget {
  final String userId;

  const AllMyRequestsScreen({super.key, required this.userId});

  @override
  State<AllMyRequestsScreen> createState() => _AllMyRequestsScreenState();
}

class _AllMyRequestsScreenState extends State<AllMyRequestsScreen> {
  bool isLoading = true;
  List requests = [];

  @override
  void initState() {
    super.initState();
    fetchMyRequests();
  }

  Future<void> fetchMyRequests() async {
    try {
      final response = await http.get(
        Uri.parse(
          "https://bgnu.space/api/all_my_requests?user_id=${widget.userId}",
        ),
      );

      final decoded = jsonDecode(response.body);

      if (response.statusCode == 200 && decoded["status"] == true) {
        setState(() {
          requests = decoded["data"] ?? [];
        });
      } else {
        showSnack(decoded["message"] ?? "Failed to load requests");
      }
    } catch (e) {
      showSnack("Something went wrong");
    } finally {
      setState(() => isLoading = false);
    }
  }

  void showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: Colors.red),
    );
  }

  // ================= STATUS LOGIC =================
  Color getStatusColor(String status) {
    switch (status) {
      case "0":
        return Colors.orange; // Pending
      case "1":
        return Colors.green; // Accepted
      default:
        return Colors.red; // Rejected
    }
  }

  String getStatusText(String status) {
    switch (status) {
      case "0":
        return "Pending";
      case "1":
        return "Accepted";
      default:
        return "Rejected";
    }
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text(
          "My Scholar Requests",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.normal),
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : requests.isEmpty
              ? const Center(
                  child: Text(
                    "No requests found",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  itemCount: requests.length,
                  itemBuilder: (context, index) {
                    final req = requests[index];

                    final status =
                        req["status"]?.toString() ?? "2";

                    return Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 2,
                      child: ListTile(
                        title: Text(
                          req["receiver_name"] ?? "Unknown",
                          style: const TextStyle(
                            color: Colors.deepPurple,
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(req["receiver_email"] ?? ""),
                            Text(
                              req["created_at"] ?? "",
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                        trailing: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: getStatusColor(status),
                            foregroundColor: Colors.white,
                          ),
                          onPressed: null,
                          child: Text(
                            getStatusText(status),
                            style: const TextStyle(
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}