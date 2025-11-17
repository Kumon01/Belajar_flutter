import 'package:flutter/material.dart';
import 'package:list_student/widgets/member_card.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List studentList = [];
  String classesSelected = 'X';
  String majorSelected = 'PPLG';
  String genderSelected = 'Male';
  TextEditingController studentName = TextEditingController();
  TextEditingController age = TextEditingController();
  final List<DropdownMenuEntry<String>> listClasess =
      <DropdownMenuEntry<String>>[
        const DropdownMenuEntry(value: "X", label: "X"),
        const DropdownMenuEntry(value: "XI", label: "XI"),
        const DropdownMenuEntry(value: "XII", label: "XII"),
      ];
  final List<DropdownMenuEntry<String>>
  listMajors = <DropdownMenuEntry<String>>[
    const DropdownMenuEntry(
      value: "PPLG",
      label: "Pengembangan Perangkat Lunak & Gim (PPLG)",
    ),
    const DropdownMenuEntry(
      value: "TJKT",
      label: "Teknik Jaringan Komputer & Telekomunikasi",
    ),
    const DropdownMenuEntry(
      value: "MPLB",
      label: "Manajemen Perkantoran & Layanan Bisnis",
    ),
    const DropdownMenuEntry(value: "HR", label: "Hotel & Restoran"),
    const DropdownMenuEntry(value: "DKV", label: "Desain Komunikasi Visual"),
    const DropdownMenuEntry(value: "TKR", label: "Teknik Kendaraan Ringan"),
    const DropdownMenuEntry(value: "TBSM", label: "Teknik Bisnis Sepeda Motor"),
    const DropdownMenuEntry(value: "TM", label: "Teknik Mesin"),
  ];
  final List<DropdownMenuEntry<String>> genderList =
      <DropdownMenuEntry<String>>[
        const DropdownMenuEntry(value: "Male", label: "Male"),
        const DropdownMenuEntry(value: "Female", label: "Female"),
      ];

  void _showModalSheet() => showModalBottomSheet(
    context: context,
    builder: (builder) {
      return Container(
        width: double.infinity,
        height: 600.0,
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                "Add Student",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: studentName,
                keyboardType: TextInputType.text,
                decoration: const InputDecoration(labelText: 'Student Name'),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: DropdownMenu(
                initialSelection: classesSelected,
                width: double.infinity,
                dropdownMenuEntries: listClasess,
                onSelected: (String? value) {
                  setState(() {
                    classesSelected = value as String;
                  });
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: DropdownMenu(
                initialSelection: majorSelected,
                width: double.infinity,
                dropdownMenuEntries: listMajors,
                onSelected: (String? value) {
                  setState(() {
                    majorSelected = value as String;
                  });
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: DropdownMenu(
                initialSelection: genderSelected,
                width: double.infinity,
                dropdownMenuEntries: genderList,
                onSelected: (String? value) {
                  setState(() {
                    genderSelected = value as String;
                  });
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: age,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Age'),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                print("VALUE STUDENT NAME: ${studentName.text}");
                print("VALUE STUDENT CLASS: $classesSelected");
                print("VALUE STUDENT MAJOR: $majorSelected");
                print("VALUE STUDENT GENDER: $genderSelected");
                print("VALUE STUDENT AGE: ${age.text}");

                if (age.text == "" || studentName.text == "") {
                  Navigator.pop(context);
                  const snackdemo = SnackBar(
                    content: Text('Student name and age must be filled!'),
                    backgroundColor: Colors.red,
                    elevation: 10,
                    behavior: SnackBarBehavior.floating,
                    margin: EdgeInsets.all(5),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(snackdemo);
                  return;
                }

                studentList.add({
                  "name": studentName.text,
                  "classess": classesSelected,
                  "major": majorSelected,
                  "age": age.text,
                  "gender": genderSelected,
                });
                Navigator.pop(context);

                print("STUDENT LIST ADDED: $studentList");
              },
              child: const Text(
                "Submit",
                style: TextStyle(color: Colors.green),
              ),
            ),
          ],
        ),
      );
    },
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          "List Student",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Color(0XFF5a7c91),
        padding: EdgeInsets.all(20),
        child: ListView(
          children: [
            if (studentList.isEmpty) ...[
              const Text(
                "Student Has not added",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],

            for (int index = 0; index < studentList.length; index++) ...[
              MemberCard(
                name: studentList[index]['name'].toString(),
                classes: studentList[index]['classess'].toString(),
                major: studentList[index]['major'].toString(),
                age: int.parse(studentList[index]['age'].toString()),
                gender: studentList[index]['gender'].toString(),
              ),
            ],
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showModalSheet,
        child: Text("+"),
      ),
    );
  }
}