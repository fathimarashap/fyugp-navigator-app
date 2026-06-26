import 'package:flutter/material.dart';

class CGPACalculator extends StatefulWidget {
  const CGPACalculator({super.key});

  @override
  State<CGPACalculator> createState() => _CGPACalculatorState();
}

class _CGPACalculatorState extends State<CGPACalculator> with SingleTickerProviderStateMixin {
  late TabController tabController;

  final List<int> semesterCredits = [21, 21, 22, 21, 23, 25, 20, 24];
  final List<TextEditingController> sgpaControllers =
      List.generate(8, (index) => TextEditingController());

  double cgpa = 0.0;
  int semestersToShow = 6;

  // For target calculator
  int completedSemesters = 1;
  final TextEditingController targetCGPAController = TextEditingController();
  final List<TextEditingController> completedSGPAControllers =
      List.generate(8, (index) => TextEditingController());
  String targetResult = '';

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
  }

  void calculateCGPA() {
    double totalCreditPoints = 0;
    double totalCredits = 0;

    for (int i = 0; i < semestersToShow; i++) {
      final text = sgpaControllers[i].text;
      if (text.isNotEmpty) {
        final sgpa = double.tryParse(text) ?? 0;
        totalCreditPoints += sgpa * semesterCredits[i];
        totalCredits += semesterCredits[i];
      }
    }

    setState(() {
      cgpa = totalCredits > 0 ? totalCreditPoints / totalCredits : 0;
    });
  }

  void calculateTargetSGPA() {
    final targetText = targetCGPAController.text;
    if (targetText.isEmpty) {
      setState(() => targetResult = 'Enter your target CGPA');
      return;
    }

    final targetCGPA = double.tryParse(targetText);
    if (targetCGPA == null) {
      setState(() => targetResult = 'Enter a valid number');
      return;
    }

    final totalProgrammeCredits = semestersToShow == 6 ? 133 : 177;

    double earnedCreditPoints = 0;
    double earnedCredits = 0;

    for (int i = 0; i < completedSemesters; i++) {
      final text = completedSGPAControllers[i].text;
      if (text.isEmpty) {
        setState(() => targetResult = 'Enter SGPA for all completed semesters');
        return;
      }
      final sgpa = double.tryParse(text) ?? 0;
      earnedCreditPoints += sgpa * semesterCredits[i];
      earnedCredits += semesterCredits[i];
    }

    double remainingCredits = 0;
    for (int i = completedSemesters; i < semestersToShow; i++) {
      remainingCredits += semesterCredits[i];
    }

    if (remainingCredits == 0) {
      setState(() => targetResult = 'No remaining semesters to plan for');
      return;
    }

    final neededCreditPoints = targetCGPA * totalProgrammeCredits;
    final remainingCreditPoints = neededCreditPoints - earnedCreditPoints;
    final requiredSGPA = remainingCreditPoints / remainingCredits;

    setState(() {
      if (requiredSGPA > 10) {
        targetResult = 'Not achievable. Even a perfect 10 SGPA in remaining semesters won\'t reach this target.';
      } else if (requiredSGPA < 0) {
        targetResult = 'You have already secured this CGPA or higher.';
      } else {
        targetResult = 'You need an average SGPA of ${requiredSGPA.toStringAsFixed(3)} in your remaining ${semestersToShow - completedSemesters} semester(s).';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFDD94),
        title: const Text('CGPA Calculator', style: TextStyle(color: Color(0xFF333333))),
        iconTheme: const IconThemeData(color: Color(0xFF333333)),
        bottom: TabBar(
          controller: tabController,
          labelColor: const Color(0xFF333333),
          indicatorColor: const Color(0xFF333333),
          tabs: const [
            Tab(text: 'Calculate CGPA'),
            Tab(text: 'Target SGPA'),
          ],
        ),
      ),
      body: TabBarView(
        controller: tabController,
        children: [
          buildCGPATab(),
          buildTargetTab(),
        ],
      ),
    );
  }

  Widget buildCGPATab() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ChoiceChip(
                label: const Text('3 Year (Sem 1-6)'),
                selected: semestersToShow == 6,
                onSelected: (selected) {
                  setState(() {
                    semestersToShow = 6;
                    calculateCGPA();
                  });
                },
              ),
              const SizedBox(width: 12),
              ChoiceChip(
                label: const Text('4 Year (Sem 1-8)'),
                selected: semestersToShow == 8,
                onSelected: (selected) {
                  setState(() {
                    semestersToShow = 8;
                    calculateCGPA();
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
          Expanded(
            child: ListView.builder(
              itemCount: semestersToShow,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text('Semester ${index + 1} (${semesterCredits[index]} credits)'),
                      ),
                      Expanded(
                        child: TextField(
                          controller: sgpaControllers[index],
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          decoration: const InputDecoration(
                            hintText: 'SGPA',
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                          onChanged: (value) => calculateCGPA(),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFFFDD94).withOpacity(0.4),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFFFDD94), width: 2),
            ),
            child: Column(
              children: [
                const Text('Your CGPA', style: TextStyle(fontSize: 14, color: Color(0xFF888888))),
                const SizedBox(height: 8),
                Text(
                  cgpa.toStringAsFixed(3),
                  style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF333333)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTargetTab() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Target CGPA', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(
              controller: targetCGPAController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                hintText: 'e.g. 8.0',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            const Text('How many semesters have you completed?', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            DropdownButton<int>(
              value: completedSemesters,
              isExpanded: true,
              items: List.generate(semestersToShow - 1, (index) => index + 1)
                  .map((value) => DropdownMenuItem(value: value, child: Text('$value semester(s)')))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  completedSemesters = value!;
                });
              },
            ),
            const SizedBox(height: 20),
            const Text('Enter SGPA for completed semesters', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            ...List.generate(completedSemesters, (index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Expanded(flex: 2, child: Text('Semester ${index + 1}')),
                    Expanded(
                      child: TextField(
                        controller: completedSGPAControllers[index],
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(
                          hintText: 'SGPA',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: calculateTargetSGPA,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFDD94),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Calculate', style: TextStyle(color: Color(0xFF333333), fontWeight: FontWeight.w600)),
              ),
            ),
            const SizedBox(height: 20),
            if (targetResult.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(16),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFFA897B).withOpacity(0.3),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFFA897B)),
                ),
                child: Text(targetResult, style: const TextStyle(fontSize: 15)),
              ),
          ],
        ),
      ),
    );
  }
}