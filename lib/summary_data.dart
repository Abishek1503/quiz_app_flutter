import 'package:flutter/material.dart';
import 'package:new_app/identifier_code.dart';




class SummaryDatum extends StatelessWidget {
  const SummaryDatum({super.key, required this.summData});

  final List<Map<String, Object>> summData;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400,
      child: SingleChildScrollView(
        child: Column(
          children: summData.map((data) {
            return IdentifierCode(questionDetails: data);
          }).toList(),
        ),
      ),
    );
  }
}
