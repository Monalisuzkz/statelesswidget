import 'package:flutter/material.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  final List<Map<String, String>> subjects = const [
    {
      "subject_name": "CCE 106	APPLICATIONS DEV'T AND EMERGING TECHNOLOGIES",
      "instructor": "Mr. Don Toliver",
      "schedule": "Mon/Sat 10:00 - 12:00 AM"
    },
    {
      "subject_name": "CAED 500C	CAREER AND PERSONALITY DEVELOPMENT",
      "instructor": "Mrs. Sheyaa Bin",
      "schedule": "Thu/Sat 1:00 - 2:30 PM"
    },
    {
      "subject_name": "	IT 23	SYSTEMS ADMINISTRATION AND MAINTENANCE",
      "instructor": "Mr. Bean",
      "schedule": "Mon/Wed 8:00 - 11:00 AM"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Student Dashboard",
          style: TextStyle(color: Color(0xFFFAF9F6)),
        ),
        backgroundColor: const Color(0xFF2F358F),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Color(0xFFFAF9F6)),
            onPressed: () {
                debugPrint("Logout clicked");
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Row
            Row(
              children: [
                const CircleAvatar(
                  radius: 35,
                  backgroundImage: AssetImage("assets/profile_ammar.png"),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Ammar Al-Assaf",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    Text("ID: 537-216"),
                    Text("BSIT 4TH YEAR"),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            Card(
              elevation: 2,
              color: Colors.indigo.shade50,
              child: Column(
                children: const [
                  ListTile(
                    leading: Icon(Icons.email),
                    title: Text("Ammarthef@gmail.com"),
                  ),
                  Divider(height: 0),
                  ListTile(
                    leading: Icon(Icons.phone),
                    title: Text("+63 912 345 6789"),
                  ),
                  Divider(height: 0),
                  ListTile(
                    leading: Icon(Icons.location_on),
                    title: Text("Toril, Davao City, Philippines"),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Subjects",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Column(
              children: subjects.map((subject) {
                return Card(
                  color: Colors.indigo.shade50,
                  child: ListTile(
                    title: Text(subject["subject_name"]!),
                    subtitle: Text(
                      "Instructor: ${subject["instructor"]}\n"
                      "Schedule: ${subject["schedule"]}",
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          debugPrint("Add Subject Clicked!");
        },
        backgroundColor: const Color(0xFF2F358F),
        child: const Icon(Icons.add, color: Color(0xFFFAF9F6)),
      ),
    );
  }
}
