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

  final List<DropdownMenuEntry<String>> listClasess = [
    DropdownMenuEntry(value: "X", label: "X"),
    DropdownMenuEntry(value: "XI", label: "XI"),
    DropdownMenuEntry(value: "XII", label: "XII"),
  ];

  final List<DropdownMenuEntry<String>> listMajors = [
    DropdownMenuEntry(value: "PPLG", label: "Pengembangan Perangkat Lunak & Gim (PPLG)"),
    DropdownMenuEntry(value: "TJKT", label: "Teknik Jaringan Komputer & Telekomunikasi"),
    DropdownMenuEntry(value: "MPLB", label: "Manajemen Perkantoran & Layanan Bisnis"),
    DropdownMenuEntry(value: "HR", label: "Hotel & Restoran"),
    DropdownMenuEntry(value: "DKV", label: "Desain Komunikasi Visual"),
    DropdownMenuEntry(value: "TKR", label: "Teknik Kendaraan Ringan"),
    DropdownMenuEntry(value: "TBSM", label: "Teknik Bisnis Sepeda Motor"),
    DropdownMenuEntry(value: "TM", label: "Teknik Mesin"),
  ];

  final List<DropdownMenuEntry<String>> genderList = [
    DropdownMenuEntry(value: "Male", label: "Male"),
    DropdownMenuEntry(value: "Female", label: "Female"),
  ];

  void _showAddModal() {
    studentName.clear();
    age.clear();
    classesSelected = "X";
    majorSelected = "PPLG";
    genderSelected = "Male";

    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Container(
          width: double.infinity,
          height: 600,
          child: ListView(
            children: [
              Padding(
                padding: EdgeInsets.all(16),
                child: Text("Add Student", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              Padding(
                padding: EdgeInsets.all(8),
                child: TextField(
                  controller: studentName,
                  decoration: InputDecoration(labelText: "Student Name"),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(8),
                child: DropdownMenu(
                  initialSelection: classesSelected,
                  width: double.infinity,
                  dropdownMenuEntries: listClasess,
                  onSelected: (v) => classesSelected = v!,
                ),
              ),
              Padding(
                padding: EdgeInsets.all(8),
                child: DropdownMenu(
                  initialSelection: majorSelected,
                  width: double.infinity,
                  dropdownMenuEntries: listMajors,
                  onSelected: (v) => majorSelected = v!,
                ),
              ),
              Padding(
                padding: EdgeInsets.all(8),
                child: DropdownMenu(
                  initialSelection: genderSelected,
                  width: double.infinity,
                  dropdownMenuEntries: genderList,
                  onSelected: (v) => genderSelected = v!,
                ),
              ),
              Padding(
                padding: EdgeInsets.all(8),
                child: TextField(
                  controller: age,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: "Age"),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  if (studentName.text.isEmpty || age.text.isEmpty) {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Student name and age must be filled!")),
                    );
                    return;
                  }

                  setState(() {
                    studentList.add({
                      "name": studentName.text,
                      "classess": classesSelected,
                      "major": majorSelected,
                      "gender": genderSelected,
                      "age": age.text,
                    });
                  });
                  
                  Navigator.pop(context);
                },
                child: Text("Submit", style: TextStyle(color: Colors.green)),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showEditModal(int index) {
    studentName.text = studentList[index]["name"];
    age.text = studentList[index]["age"];
    classesSelected = studentList[index]["classess"];
    majorSelected = studentList[index]["major"];
    genderSelected = studentList[index]["gender"];

    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Container(
          width: double.infinity,
          height: 600,
          child: ListView(
            children: [
              Padding(
                padding: EdgeInsets.all(16),
                child: Text("Update Student", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              Padding(
                padding: EdgeInsets.all(8),
                child: TextField(
                  controller: studentName,
                  decoration: InputDecoration(labelText: "Student Name"),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(8),
                child: DropdownMenu(
                  initialSelection: classesSelected,
                  width: double.infinity,
                  dropdownMenuEntries: listClasess,
                  onSelected: (v) => classesSelected = v!,
                ),
              ),
              Padding(
                padding: EdgeInsets.all(8),
                child: DropdownMenu(
                  initialSelection: majorSelected,
                  width: double.infinity,
                  dropdownMenuEntries: listMajors,
                  onSelected: (v) => majorSelected = v!,
                ),
              ),
              Padding(
                padding: EdgeInsets.all(8),
                child: DropdownMenu(
                  initialSelection: genderSelected,
                  width: double.infinity,
                  dropdownMenuEntries: genderList,
                  onSelected: (v) => genderSelected = v!,
                ),
              ),
              Padding(
                padding: EdgeInsets.all(8),
                child: TextField(
                  controller: age,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: "Age"),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    studentList[index] = {
                      "name": studentName.text,
                      "classess": classesSelected,
                      "major": majorSelected,
                      "gender": genderSelected,
                      "age": age.text,
                    };
                  });

                  Navigator.pop(context);
                },
                child: Text("Update", style: TextStyle(color: Colors.blue)),
              ),
            ],
          ),
        );
      },
    );
  }

  void _deleteStudent(int index) {
    setState(() {
      studentList.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("List Student", style: TextStyle(color: Colors.white)),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Color(0xFF5a7c91),
        padding: EdgeInsets.all(20),
        child: ListView(
          children: [
            if (studentList.isEmpty)
              Text(
                "Student Has not added",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            for (int index = 0; index < studentList.length; index++)
              MemberCard(
                name: studentList[index]['name'],
                classes: studentList[index]['classess'],
                major: studentList[index]['major'],
                gender: studentList[index]['gender'],
                age: int.parse(studentList[index]['age']),
                onEdit: () => _showEditModal(index),
                onDelete: () => _deleteStudent(index),
              ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddModal,
        child: Text("+"),
      ),
    );
  }
}
