import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  // قائمة الطلاب الكاملة
  final List<Map<String, String>> allStudents = [
    {"name": "Ahmed Ali", "dept": "IT", "year": "Second Year"},
    {"name": "Sara Mohammed", "dept": "CS", "year": "First Year"},
    {"name": "Yousef Nasser", "dept": "IS", "year": "Third Year"},
    {"name": "Lina Khaled", "dept": "IT", "year": "Fourth Year"},
    {"name": "Omar Salem", "dept": "CS", "year": "Second Year"},
    {"name": "Rana Adel", "dept": "IS", "year": "First Year"},
    {"name": "Mariam Saeed", "dept": "IT", "year": "Third Year"},
    {"name": "Huda Abdullah", "dept": "CS", "year": "Fourth Year"},
    {"name": "Khalid Mansour", "dept": "IT", "year": "First Year"},
    {"name": "Noor Salem", "dept": "IS", "year": "Second Year"},
    {"name": "Abdulrahman Yaser", "dept": "CS", "year": "Third Year"},
    {"name": "Fatima Jamal", "dept": "IT", "year": "Second Year"},
    {"name": "Ali Mohammed", "dept": "IS", "year": "Fourth Year"},
    {"name": "Reem Fadhel", "dept": "IT", "year": "Third Year"},
    {"name": "Sami Adel", "dept": "CS", "year": "First Year"},
    {"name": "Aisha Ibrahim", "dept": "IS", "year": "Second Year"},
    {"name": "Mahmoud Saleh", "dept": "IT", "year": "Fourth Year"},
  ];

  // قائمة العرض (تتغير عند الفلترة)
  late List<Map<String, String>> filteredStudents;

  @override
  void initState() {
    super.initState();
    // أول مرة نعرض كل الطلاب
    filteredStudents = allStudents;
  }

  // فلترة حسب القسم
  void filterByDept(String dept) {
    setState(() {
      if (dept == "ALL") {
        filteredStudents = allStudents;
      } else {
        filteredStudents = allStudents
            .where((student) => student["dept"] == dept)
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () => filterByDept("ALL"),
                child: const Text("All"),
              ),
              ElevatedButton(
                onPressed: () => filterByDept("IT"),
                child: const Text("IT"),
              ),
              ElevatedButton(
                onPressed: () => filterByDept("CS"),
                child: const Text("CS"),
              ),
              ElevatedButton(
                onPressed: () => filterByDept("IS"),
                child: const Text("IS"),
              ),
            ],
          ),

          SizedBox(height: 10),

          Expanded(
            child: ListView.builder(
              itemCount: filteredStudents.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.person),
                  title: Text(filteredStudents[index]["name"]!),
                  subtitle: Text(
                    "${filteredStudents[index]["dept"]} - ${filteredStudents[index]["year"]}",
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
