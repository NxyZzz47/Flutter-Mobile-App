import 'package:flutter/material.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Info')),
      body: const SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),
            CircleAvatar(
              radius: 80,
              backgroundImage: AssetImage('assets/images/isme.jpeg'),
            ),
            Text(
              'Thanesuan Phetnused',
              style: TextStyle(fontFamily: 'Pacifico', fontSize: 30),
            ),
            Text(
              'STUDENT',
              style: TextStyle(fontFamily: 'SourceSans3', fontSize: 20),
            ),
            SizedBox(
              height: 30,
              width: 150,
              child: Divider(color: Colors.lightBlueAccent, thickness: 5),
            ),
            _InfoRow(icon: Icons.person, text: 'Name : Thanesuan Phetnused'),
            _InfoRow(icon: Icons.book, text: 'Major : Computer Science'),
            _InfoRow(icon: Icons.school, text: 'University : SKRU'),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      color: Colors.grey,
      child: Row(
        children: [
          Icon(icon, color: Colors.black),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
