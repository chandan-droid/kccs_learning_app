import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SubjectChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  const SubjectChip({
    required this.label,
    this.selected = false,
    this.onTap,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Chip(
        label: Text(label),
        backgroundColor: selected ? Colors.amber : Colors.grey[200],
        labelStyle: TextStyle(color: selected ? Colors.black : Colors.grey[800]),
      ),
    );
  }
}
