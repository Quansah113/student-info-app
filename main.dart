import 'package:flutter/material.dart';

void main() {
  runApp(StudentInfoApp());
}

class StudentInfoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Student Information Manager",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int studentCount = 0;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Student Info Manager")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // a) Welcome Dashboard
            Text(
              "Name: Richmond Quansah\nCourse: BSc Information Technology\nUniversity: University Of Energy And Natural Resources",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),

            // b) Interactive Notification
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Hello, Your Name! Welcome to the Student Info Manager."),
                  ),
                );
              },
              child: Text("Show Alert"),
            ),
            SizedBox(height: 20),

            // c) Student Counter
            Text("Number of Students: $studentCount",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () => setState(() => studentCount++),
                  icon: Icon(Icons.add, size: 30),
                ),
                IconButton(
                  onPressed: () {
                    if (studentCount > 0) {
                      setState(() => studentCount--);
                    }
                  },
                  icon: Icon(Icons.remove, size: 30),
                ),
              ],
            ),
            SizedBox(height: 20),

            // d) Student Login Form
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(labelText: "Password"),
            ),
            ElevatedButton(
              onPressed: () {
                final email = emailController.text;
                final password = passwordController.text;

                if (!email.contains("@")) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Invalid email format")));
                } else if (password.length < 6) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Password must be at least 6 characters")));
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Login Successful")));
                }
              },
              child: Text("Login"),
            ),
            SizedBox(height: 20),

            // e) Profile Picture Display
            Image.network(
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-HxcNc7yqnTrxxEBaBz0ICDBEx8VzwJopfQ&s.com/150", // replace with any online image
              height: 150,
              width: 150,
              fit: BoxFit.cover,
            ),
          ],
        ),
      ),
    );
  }
}
