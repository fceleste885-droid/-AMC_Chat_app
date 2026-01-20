import 'package:flutter/material.dart';
import 'screens/chat_screen.dart'; // ← Points to FULL chat screen

void main() {
  runApp(const ChatApp());
}

class ChatApp extends StatelessWidget {
  const ChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chat UI Lab - Complete ✅',
      theme: ThemeData(
        // Define the overall brightness and color scheme
        brightness: Brightness.light,
        primaryColor: const Color(0xFF005A9C), // A deeper, more professional blue
        scaffoldBackgroundColor: const Color(0xFFF0F4F8), // A soft, light grey background

        // Define a modern color scheme using ColorScheme
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF005A9C),
          secondary: const Color(0xFF00A9E0), // A vibrant accent color
          background: const Color(0xFFF0F4F8),
          error: const Color(0xFFD32F2F),
        ),

        // Use Material 3 for modern components
        useMaterial3: true,

        // Customize the AppBar theme
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF005A9C), // Match primary color
          foregroundColor: Colors.white, // White text and icons
          elevation: 2,
          titleTextStyle: TextStyle(
            fontSize: 20.0,
            fontWeight: FontWeight.w600, // Bolder title
          ),
        ),

        // Customize Text Field theme (will affect your InputBar)
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.0), // Rounded corners
            borderSide: BorderSide.none, // No border
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.0),
            borderSide: const BorderSide(color: Color(0xFF005A9C)), // Highlight when focused
          ),
          hintStyle: TextStyle(color: Colors.grey.shade500),
        ),

        // Customize ElevatedButton theme
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF005A9C), // Button color
            foregroundColor: Colors.white, // Text/icon color
            shape: const CircleBorder(),
            padding: const EdgeInsets.all(16),
          ),
        ),
      ),
      // CORRECTED LINE: Removed 'const' because ChatScreen is not a const constructor.
      home: ChatScreen(), // ← Uses your FULL ChatScreen
      debugShowCheckedModeBanner: false, // Clean screen
    );
  }
}
