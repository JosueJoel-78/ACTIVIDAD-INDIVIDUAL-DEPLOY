// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String apiResponse = 'Cargando...';

  Future<void> fetchData() async {
    final url = dotenv.env['API_URL']!;
    final response = await http.get(Uri.parse(url));
    setState(() {
      apiResponse = response.body;
    });
  }

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  @override
  Widget build(BuildContext context) {
    final envName = dotenv.env['ENV_NAME'] ?? 'Desconocido';
    return Scaffold(
      appBar: AppBar(title: Text('Entorno: $envName')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Text(apiResponse),
        ),
      ),
    );
  }
}
