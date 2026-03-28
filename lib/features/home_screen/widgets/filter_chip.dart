import 'package:flutter/material.dart';

class FilterChipWidget extends StatelessWidget {
  final String label;

  const FilterChipWidget({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        backgroundColor: Colors.grey.shade200,
        onSelected: (bool value) {  },
      ),
    );
  }
}