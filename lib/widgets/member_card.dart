import 'package:flutter/material.dart';

class MemberCard extends StatelessWidget {
  MemberCard({
    super.key,
    required this.name,
    required this.classes,
    required this.major,
    required this.gender,
    required this.age,
  });

  String name = "";
  String classes = "";
  String major = "";
  String gender = "";
  int age = 0;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Name: $name",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                Text(
                  "Classes: $classes",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                Text(
                  "Major: $major",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                Text(
                  "Gender: $gender",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                Text(
                  "Year: $age Years Old",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
              ],
            ),
            Column(
              children: [
                IconButton(
                  color: Colors.yellow[800],
                  onPressed: () {},
                  icon: Icon(Icons.edit),
                ),
                IconButton(
                  color: Colors.red[800],
                  onPressed: () {},
                  icon: Icon(Icons.delete),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}