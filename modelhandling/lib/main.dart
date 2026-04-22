import 'package:flutter/material.dart';
import 'package:modelhandling/screen/chat_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: "https://odrjpyyesqhhrfaaqbsg.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im9kcmpweXllc3FoaHJmYWFxYnNnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzY4MTgwMjksImV4cCI6MjA5MjM5NDAyOX0.nrKJKJcn-8qmtEY4TXuMpoMnTJrgb-n3WVtzgfzpJEY",
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: ChatPage(username: 'Lyle'),
    );
  }
}
