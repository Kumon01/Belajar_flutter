import 'package:flutter/material.dart';

class MemberCard extends StatelessWidget {
  MemberCard({
    super.key,
    required this.name,
    required this.classes,
    required this.major,
    required this.gender,
    required this.age,
    required this.onEdit,
    required this.onDelete,
  });

  String name;
  String classes;
  String major;
  String gender;
  int age = 0;

  VoidCallback onEdit;
  VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Name: $name",
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                SizedBox(height: 6),
                Text(
                  "Classes: $classes",
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                SizedBox(height: 6),
                Text(
                  "Major: $major",
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                SizedBox(height: 6),
                Text(
                  "Gender: $gender",
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                SizedBox(height: 6),
                Text(
                  "Year: $age Years Old",
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ],
            ),
            Column(
              children: [
                IconButton(
                  color: Colors.yellow[700],
                  iconSize: 28,
                  onPressed: onEdit,
                  icon: const Icon(Icons.edit),
                ),
                SizedBox(height: 8),
                IconButton(
                  color: Colors.red[700],
                  iconSize: 28,
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
