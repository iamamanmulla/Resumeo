import 'dart:io';
import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';

class ResumePreviewPage extends StatelessWidget {
  final Map<String, dynamic> resumeData;

  const ResumePreviewPage({super.key, required this.resumeData});

  Future<void> _downloadPDF(BuildContext context) async {
    final pdf = await _buildPDF();
    final output = await getApplicationDocumentsDirectory();
    final file = File("${output.path}/resume.pdf");
    await file.writeAsBytes(await pdf.save());

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('PDF saved to ${file.path}')),
    );
  }

  Future<void> _sharePDF(BuildContext context) async {
    final pdf = await _buildPDF();
    final output = await getTemporaryDirectory();
    final file = File("${output.path}/resume.pdf");
    await file.writeAsBytes(await pdf.save());

    await Share.shareXFiles([XFile(file.path)], text: 'Check out my resume!');
  }

  Future<pw.Document> _buildPDF() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(resumeData['name'] ?? '',
                style:
                    pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
            pw.Text(resumeData['email'] ?? ''),
            pw.Text(resumeData['phone'] ?? ''),
            pw.SizedBox(height: 16),
            pw.Text('Summary',
                style:
                    pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
            pw.Text(resumeData['summary'] ?? ''),
            pw.SizedBox(height: 12),
            pw.Text('Skills',
                style:
                    pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
            pw.Text((resumeData['skills'] as List).join(', ')),
            pw.SizedBox(height: 12),
            pw.Text('Experience',
                style:
                    pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
            pw.Text(resumeData['experience'] ?? ''),
            pw.SizedBox(height: 12),
            pw.Text('Education',
                style:
                    pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
            pw.Text(resumeData['education'] ?? ''),
          ],
        ),
      ),
    );

    return pdf;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resume Preview'),
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            tooltip: 'Download PDF',
            onPressed: () => _downloadPDF(context),
          ),
          IconButton(
            icon: const Icon(Icons.share),
            tooltip: 'Share Resume',
            onPressed: () => _sharePDF(context),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Material(
          elevation: 2,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16.0),
            child: ListView(
              children: [
                sectionTitle('👤 Personal Info'),
                textRow('Name', resumeData['name']),
                textRow('Email', resumeData['email']),
                textRow('Phone', resumeData['phone']),
                const SizedBox(height: 16),
                sectionTitle('📝 Summary'),
                Text(resumeData['summary'] ?? '',
                    style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 16),
                sectionTitle('💡 Skills'),
                Wrap(
                  spacing: 8,
                  children: (resumeData['skills'] as List<dynamic>)
                      .map((skill) => Chip(label: Text(skill.trim())))
                      .toList(),
                ),
                const SizedBox(height: 16),
                sectionTitle('💼 Experience'),
                Text(resumeData['experience'] ?? '',
                    style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 16),
                sectionTitle('🎓 Education'),
                Text(resumeData['education'] ?? '',
                    style: const TextStyle(fontSize: 16)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.teal,
      ),
    );
  }

  Widget textRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(
        '$label: ${value ?? ""}',
        style: const TextStyle(fontSize: 16),
      ),
    );
  }
}
