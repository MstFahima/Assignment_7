import 'package:flutter/material.dart';

class Converter extends StatefulWidget {
  const Converter({super.key});
  @override
  State<StatefulWidget> createState() => _ConverterState();
}

class _ConverterState extends State<Converter> {
  late TextEditingController marksController;
  String result = "";
  String? errorText;

  @override
  void initState() {
    super.initState();
    marksController = TextEditingController();
  }

  @override
  void dispose() {
    marksController.dispose();
    super.dispose();
  }

  void calculateGrade() {
    setState(() {
      errorText = null;
      result = "";

      if (marksController.text.isEmpty) {
        errorText = "Please enter marks!";
        return;
      }

      double? marks = double.tryParse(marksController.text);
      if (marks == null || marks < 0 || marks > 100) {
        errorText = "Enter marks between 0-100";
        return;
      }

      result = _getGrade(marks);
    });
  }

  String _getGrade(double marks) {
    const grades = [
      (90.0, "A+", "Excellent"),
      (80.0, "A", "Very Good"),
      (70.0, "B", "Good"),
      (60.0, "C", "Average"),
      (50.0, "D", "Pass"),
      (0.0, "F", "Fail"),
    ];

    for (final (threshold, grade, description) in grades) {
      if (marks >= threshold) {
        return "Grade: $grade ($description)";
      }
    }
    return "Grade: F (Fail)";
  }

  void clearFields() {
    setState(() {
      marksController.clear();
      result = "";
      errorText = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Grade Converter"), centerTitle: true),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        "Marks to Grade Converter",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 24),
                      TextFormField(
                        controller: marksController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          errorText: errorText,
                          hintText: "Enter marks (0-100)",
                          labelText: "Marks",
                          prefixIcon: const Icon(Icons.school),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: calculateGrade,
                              child: const Text("Convert"),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: clearFields,
                              child: const Text("Clear"),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      if (result.isNotEmpty)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Theme.of(
                              context,
                            ).colorScheme.primary.withOpacity(0.1),
                            border: Border.all(
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            result,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
