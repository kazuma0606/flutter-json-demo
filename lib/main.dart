
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';

part 'main.g.dart';

@JsonSerializable()
class UserDto {
  final String id;
  final String name;
  final String email;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  UserDto({
    required this.id,
    required this.name,
    required this.email,
    required this.createdAt,
  });

  factory UserDto.fromJson(Map<String, dynamic> json) => _$UserDtoFromJson(json);
  Map<String, dynamic> toJson() => _$UserDtoToJson(this);
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  UserDto? _user;
  bool _isLoading = false;

  Future<void> _fetchUser() async {
    setState(() {
      _isLoading = true;
    });

    // API呼び出しをシミュレートするための遅延
    await Future.delayed(const Duration(seconds: 1));

    // モックのJSONデータ
    const String jsonString = '''{
      "id": "001",
      "name": "John Doe",
      "email": "john.doe@example.com",
      "created_at": "2024-01-01T12:00:00.000Z"
    }''';

    final Map<String, dynamic> json = jsonDecode(jsonString);
    setState(() {
      _user = UserDto.fromJson(json);
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User DTO Demo'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              ElevatedButton(
                onPressed: _isLoading ? null : _fetchUser,
                child: const Text('Fetch User Data'),
              ),
              const SizedBox(height: 20),
              if (_isLoading)
                const CircularProgressIndicator()
              else if (_user != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text('ID: ${_user!.id}'),
                    Text('Name: ${_user!.name}'),
                    Text('Email: ${_user!.email}'),
                    Text('Created At: ${_user!.createdAt.toIso8601String()}'),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
