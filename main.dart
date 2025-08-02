
import 'package:flutter/material.dart';

void main() => runApp(TaskManagerApp());

class TaskManagerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Manager',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: LoginPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class LoginPage extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Вход / Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: 'Имейл / Email'),
            ),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(labelText: 'Парола / Password'),
              obscureText: true,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => DashboardPage()),
                );
              },
              child: Text('Вход / Login'),
            ),
          ],
        ),
      ),
    );
  }
}

class DashboardPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Начало / Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              title: Text('Мои задачи / My Tasks'),
              subtitle: Text('7 активни задачи'),
              trailing: Icon(Icons.list_alt),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TaskListPage())),
            ),
          ),
          Card(
            child: ListTile(
              title: Text('Прогрес / Progress'),
              subtitle: Text('64% изпълнение'),
              trailing: Icon(Icons.bar_chart),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProgressPage())),
            ),
          ),
          Card(
            child: ListTile(
              title: Text('Създай нова задача / Create New Task'),
              trailing: Icon(Icons.add_circle_outline),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CreateTaskPage())),
            ),
          ),
        ],
      ),
    );
  }
}

class TaskListPage extends StatelessWidget {
  final List<String> tasks = ["Инсталирай камера", "Програма за аларма", "Тествай контрол на достъп"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Задачи / Tasks')),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(Icons.task_alt),
            title: Text(tasks[index]),
            trailing: Icon(Icons.check_circle_outline),
          );
        },
      ),
    );
  }
}

class ProgressPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Прогрес / Progress')),
      body: Center(child: Text("Общ напредък: 64%", style: TextStyle(fontSize: 24))),
    );
  }
}

class CreateTaskPage extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Нова задача / New Task')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: 'Име на задача / Task Name'),
            ),
            TextField(
              controller: descriptionController,
              decoration: InputDecoration(labelText: 'Описание / Description'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Създай / Create'),
            ),
          ],
        ),
      ),
    );
  }
}
