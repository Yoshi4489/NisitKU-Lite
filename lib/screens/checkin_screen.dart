import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nisitku_lite/components/appBar/navbar.dart';
import 'package:nisitku_lite/components/text_header.dart';

class CheckInScreen extends StatelessWidget {
  const CheckInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: NavBar(title: "Check In",),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const TextHeader(title: "Check In", description: "เช็คอิน"),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildButtonComponent(Icons.qr_code, () {}, "Scan"),
                      _buildButtonComponent(Icons.save, () {}, "Save"),
                      _buildButtonComponent(Icons.history, () {}, "History"),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Image.asset("assets/images/scanner.png"),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  elevation: 8,
                  padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 40),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero
                  ),
                  textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  backgroundColor: Colors.white70,
                  foregroundColor: Colors.black
                ),
                child: const Text("Scan Now"),
              )
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildButtonComponent(IconData icon, Function func, String label) {
  return InkWell(
    onTap: () => func,
    borderRadius: BorderRadius.circular(12),
    child: Container(
      width: 80,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 35),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    ),
  );
}
