
import 'package:flutter/material.dart';

class BuildField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;

  const BuildField(this.controller, this.hint, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: hint,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
