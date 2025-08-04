import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Digital ID Card',
      home: IDCard(),
    );
  }
}

class IDCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text(
          'Digital ID Card',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage('images/s.jpeg'),
                ),
                SizedBox(height:15),
                Text(
                  'Sumaiya Jahan',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal[400],
                  ),
                ),
                Text(
                  'Batch:61,Department of CSE',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.purpleAccent[700],
                  ),
                ),
                SizedBox(height: 16),
                Divider(thickness: 1, color: Colors.purple[400]),
                ListTile(
                  leading: Icon(Icons.perm_identity, color: Colors.teal),
                  title: Text('ID:0182310012101177'),
                ),
                ListTile(
                  leading: Icon(Icons.email, color: Colors.teal),
                  title: Text('jahansumaiya@gmail.com'),
                ),
                ListTile(
                  leading: Icon(Icons.phone, color: Colors.teal),
                  title: Text('+8801301911111'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
