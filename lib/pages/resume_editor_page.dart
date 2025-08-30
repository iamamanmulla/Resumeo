import 'package:flutter/material.dart';
import 'package:resumeo/pages/resume_preview_page.dart';

class ResumeEditorPage extends StatefulWidget {
  const ResumeEditorPage({super.key});

  @override
  State<ResumeEditorPage> createState() => _ResumeEditorPageState();
}

class _ResumeEditorPageState extends State<ResumeEditorPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final summaryController = TextEditingController();
  final skillsController = TextEditingController();
  final experienceController = TextEditingController();
  final educationController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    summaryController.dispose();
    skillsController.dispose();
    experienceController.dispose();
    educationController.dispose();
    super.dispose();
  }

  void saveResume() {
    if (_formKey.currentState!.validate()) {
      final resumeData = {
        'name': nameController.text,
        'email': emailController.text,
        'phone': phoneController.text,
        'summary': summaryController.text,
        'skills':
            skillsController.text.split(',').map((s) => s.trim()).toList(),
        'experience': experienceController.text,
        'education': educationController.text,
      };

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ResumePreviewPage(resumeData: resumeData),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resume Editor'),
        actions: [
          IconButton(
            icon: const Icon(Icons.remove_red_eye),
            onPressed: saveResume,
            tooltip: 'Preview Resume',
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              buildField('Full Name', nameController,
                  validator: _requiredValidator),
              buildField('Email', emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: _emailValidator),
              buildField('Phone Number', phoneController,
                  keyboardType: TextInputType.phone,
                  validator: _requiredValidator),
              buildField('Professional Summary', summaryController,
                  maxLines: 3),
              buildField('Skills (comma-separated)', skillsController,
                  maxLines: 2),
              buildField('Work Experience', experienceController, maxLines: 4),
              buildField('Education', educationController, maxLines: 3),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: const Text('Preview Resume'),
                onPressed: saveResume,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildField(
    String label,
    TextEditingController controller, {
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  String? _requiredValidator(String? value) {
    return (value == null || value.trim().isEmpty)
        ? 'This field is required'
        : null;
  }

  String? _emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) return 'Email is required';
    final emailRegExp = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    return emailRegExp.hasMatch(value) ? null : 'Enter a valid email';
  }
}
