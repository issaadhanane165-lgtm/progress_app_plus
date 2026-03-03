import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.lightBlue,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: LoginPage(),
    );
  }
}

////////////////////////////////////////////////////////////
/// LOGIN PAGE
////////////////////////////////////////////////////////////

class LoginPage extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue,
      body: Center(
        child: Container(
          padding: EdgeInsets.all(20),
          margin: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Login", style: TextStyle(fontSize: 22)),
              SizedBox(height: 20),
              TextField(
                controller: emailController,
                decoration: InputDecoration(labelText: "Email"),
              ),
              TextField(
                controller: passController,
                decoration: InputDecoration(labelText: "Password"),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightBlue,
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => HomePage()),
                  );
                },
                child: Text("Enter"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// HOME PAGE
////////////////////////////////////////////////////////////

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  final pages = [MainMenu(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.lightBlue,
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// MAIN MENU PAGE
////////////////////////////////////////////////////////////

class MainMenu extends StatelessWidget {
  Widget buildBox(
    BuildContext context,
    String title,
    IconData icon,
    Widget page,
  ) {
    return GestureDetector(
      onTap: () =>
          Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 5)],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.lightBlue),
            SizedBox(height: 5),
            Text(title, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Student Portal"),
        backgroundColor: Colors.lightBlue,
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: SingleChildScrollView(
          child: Column(
            children: [
              buildBox(
                context,
                "Academic Transcripts",
                Icons.menu_book,
                TranscriptPage(),
              ),
              SizedBox(height: 15),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                children: [
                  buildBox(
                    context,
                    "Timetable",
                    Icons.schedule,
                    TimetablePage(),
                  ),
                  buildBox(
                    context,
                    "Group & Section",
                    Icons.group,
                    GroupSectionPage(),
                  ),
                  buildBox(
                    context,
                    "Exams Grades",
                    Icons.grade,
                    TranscriptPage(),
                  ),
                  buildBox(
                    context,
                    "Exam Schedule",
                    Icons.event,
                    TimetablePage(),
                  ),
                  buildBox(
                    context,
                    "Assessment",
                    Icons.assignment,
                    Placeholder(),
                  ),
                  buildBox(context, "Debt", Icons.warning, Placeholder()),
                  buildBox(
                    context,
                    "Academic Vacation",
                    Icons.beach_access,
                    Placeholder(),
                  ),
                  buildBox(
                    context,
                    "Restauration",
                    Icons.restaurant,
                    Placeholder(),
                  ),
                  buildBox(
                    context,
                    "Other Services",
                    Icons.miscellaneous_services,
                    Placeholder(),
                  ),
                  buildBox(context, "Percentage", Icons.percent, Placeholder()),
                ],
              ),
              SizedBox(height: 15),
              buildBox(
                context,
                "Enrollment",
                Icons.app_registration,
                Placeholder(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// TRANSCRIPT PAGE
////////////////////////////////////////////////////////////

class TranscriptPage extends StatelessWidget {
  final List<Map<String, dynamic>> modules = [
    {"name": "Algorithms", "grade": 14, "coef": 3},
    {"name": "Databases", "grade": 9, "coef": 2},
    {"name": "Operating Systems", "grade": 12, "coef": 3},
    {"name": "Networks", "grade": 8, "coef": 2},
    {"name": "Web Development", "grade": 15, "coef": 2},
  ];

  double calculateAverage() {
    double total = 0;
    double totalCoef = 0;
    for (var m in modules) {
      total += m["grade"] * m["coef"];
      totalCoef += m["coef"];
    }
    return total / totalCoef;
  }

  @override
  Widget build(BuildContext context) {
    double avg = calculateAverage();

    return Scaffold(
      appBar: AppBar(
        title: Text("Academic Transcript"),
        backgroundColor: Colors.lightBlue,
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            Text(
              avg >= 10 ? "Congratulations 🎉" : "Failed",
              style: TextStyle(
                fontSize: 22,
                color: avg >= 10 ? Colors.green : Colors.red,
              ),
            ),
            SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: modules.length,
                itemBuilder: (context, index) {
                  var module = modules[index];
                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 6),
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(color: Colors.grey.shade300, blurRadius: 4),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("${module["name"]} (Coef ${module["coef"]})"),
                        Text(
                          module["grade"].toString(),
                          style: TextStyle(
                            color: module["grade"] >= 10
                                ? Colors.green
                                : Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Text(
              "Average: ${avg.toStringAsFixed(2)}",
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// TIMETABLE PAGE
////////////////////////////////////////////////////////////

class TimetablePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Timetable"),
        backgroundColor: Colors.lightBlue,
      ),
      body: ListView(
        padding: EdgeInsets.all(12),
        children: [buildDay("Sunday"), buildDay("Monday"), buildDay("Tuesday")],
      ),
    );
  }

  Widget buildDay(String day) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            day,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text("Algorithms - Lecture (1h30)"),
          Text("Algorithms - TD (1h30)"),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// GROUP & SECTION PAGE
////////////////////////////////////////////////////////////

class GroupSectionPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Group & Section"),
        backgroundColor: Colors.lightBlue,
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            buildBox("Section: B"),
            SizedBox(height: 10),
            buildBox("Group: B3"),
          ],
        ),
      ),
    );
  }

  Widget buildBox(String text) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(child: Text(text, style: TextStyle(fontSize: 18))),
    );
  }
}

////////////////////////////////////////////////////////////
/// PROFILE PAGE WITH FLIP CARD
////////////////////////////////////////////////////////////

class ProfilePage extends StatefulWidget {
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool isFront = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.lightBlue),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
            SizedBox(height: 10),
            Text("Lahmar Chaima", style: TextStyle(fontSize: 20)),
            Text("Saad Dahleb University"),
            SizedBox(height: 20),

            GestureDetector(
              onTap: () => setState(() => isFront = !isFront),
              child: AnimatedContainer(
                duration: Duration(milliseconds: 500),
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.lightBlue,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: isFront
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Student Card",
                              style: TextStyle(color: Colors.white),
                            ),
                            Text(
                              "Name: Lahmar Chaima",
                              style: TextStyle(color: Colors.white),
                            ),
                            Text(
                              "Major: IT 2nd Year",
                              style: TextStyle(color: Colors.white),
                            ),
                            Text(
                              "ID: 202300123",
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        )
                      : Text(
                          "Transportation Card",
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                ),
              ),
            ),

            SizedBox(height: 20),

            Container(
              padding: EdgeInsets.all(15),
              color: Colors.red,
              child: GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => LoginPage()),
                  );
                },
                child: Center(
                  child: Text("Logout", style: TextStyle(color: Colors.white)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
