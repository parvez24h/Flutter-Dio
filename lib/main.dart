import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DioExample(),
    );
  }
}

class DioExample extends StatefulWidget {
  const DioExample({super.key});

  @override
  State<DioExample> createState() => _DioExampleState();
}

class _DioExampleState extends State<DioExample> {
  final Dio _dio = Dio();
  String _data = "Press button to fetch data";

  Future<void> getData() async {
    try {
      Response response = await _dio.get(
        "https://jsonplaceholder.typicode.com/posts/1",
      );
      setState(() {
        _data = response.data.toString();
      });
    } catch (e) {
      setState(() {
        _data = "Error: $e";
      });
    }
  }

  Future<void> postData() async {
    try {
      Response response = await _dio.post(
        "https://jsonplaceholder.typicode.com/posts",
        data: {
          "title": "foo",
          "body": "bar",
          "userId": 1,
        },
      );
      setState(() {
        _data = response.data.toString();
      });
    } catch (e) {
      setState(() {
        _data = "Error: $e";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Flutter Dio Example")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_data),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: getData,
              child: const Text("GET Request"),
            ),
            ElevatedButton(
              onPressed: postData,
              child: const Text("POST Request"),
            ),
          ],
        ),
      ),
    );
  }
}
