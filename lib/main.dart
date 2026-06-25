import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final students = [
      Student(
        name: 'Kristal Ayala',
        account: '0703200603861',
        career: 'Ingeniería en Sistemas',
        email: 'krisbetancourth1209@gmail.com',
        color: Colors.blue.shade100,
      ),
      Student(
        name: 'Lizzy Cárcamo',
        account: '0703200605632',
        career: 'Ingeniería en Sistemas',
        email: 'fericarcamo234@gmail.com',
        color: Colors.green.shade100,
      ),
      Student(
        name: 'Rafael Moncada',
        account: '0703200607412',
        career: 'Ingeniería en Sistemas',
        email: 'lito4134@gmail.com',
        color: Colors.yellow.shade100,
      ),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Registro de Estudiantes'),
          centerTitle: true,
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        ),
        body: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: students.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            return StudentCard(student: students[index]);
          },
        ),
      ),
    );
  }
}

class Student {
  final String name;
  final String account;
  final String career;
  final String email;
  final Color color;

  const Student({
    required this.name,
    required this.account,
    required this.career,
    required this.email,
    required this.color,
  });
}

class StudentCard extends StatelessWidget {
  const StudentCard({super.key, required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: student.color,
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            CircleAvatar(
              radius: 32,
              backgroundColor: Colors.white70,
              child: Text(
                student.name.isNotEmpty ? student.name[0] : '?',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    student.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text('Cuenta: ${student.account}'),
                  Text('Carrera: ${student.career}'),
                  Text('Correo: ${student.email}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
