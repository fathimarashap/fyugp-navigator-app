import 'package:flutter/material.dart';
import '../models/fourth_year_models.dart';
import '../services/fourth_year_loader.dart';
import 'pathway_detail_screen.dart';

class FourthYearScreen extends StatefulWidget {
  const FourthYearScreen({super.key});

  @override
  State<FourthYearScreen> createState() => _FourthYearScreenState();
}

class _FourthYearScreenState extends State<FourthYearScreen> {
  FourthYearData? data;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final result = await FourthYearLoader.loadData();
    setState(() {
      data = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFA897B),
        title: const Text('Fourth Year Guide', style: TextStyle(color: Color(0xFF333333))),
        iconTheme: const IconThemeData(color: Color(0xFF333333)),
      ),
      body: data == null
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Choose Your Pathway',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF333333)),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Tap a pathway to see eligibility and Semester 7-8 syllabus',
                    style: TextStyle(fontSize: 13, color: Color(0xFF888888)),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: ListView.builder(
                      itemCount: data!.pathways.length,
                      itemBuilder: (context, index) {
                        final pathway = data!.pathways[index];
                        return _buildPathwayCard(context, pathway);
                      },
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildPathwayCard(BuildContext context, Pathway pathway) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PathwayDetailScreen(pathway: pathway, data: data!),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFFFA897B).withOpacity(0.15),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFFA897B), width: 1.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  pathway.name,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333)),
                ),
                const Icon(Icons.chevron_right, color: Color(0xFFFA897B)),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              pathway.eligibility,
              style: const TextStyle(fontSize: 13, color: Color(0xFF666666)),
            ),
            const SizedBox(height: 6),
            Text(
              pathway.structure,
              style: const TextStyle(fontSize: 12, color: Color(0xFF888888)),
            ),
          ],
        ),
      ),
    );
  }
}