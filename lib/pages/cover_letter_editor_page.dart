import 'package:flutter/material.dart';

class CoverLetterEditorPage extends StatefulWidget {
  const CoverLetterEditorPage({super.key});

  @override
  State<CoverLetterEditorPage> createState() => _CoverLetterEditorPageState();
}

class _CoverLetterEditorPageState extends State<CoverLetterEditorPage> {
  final _formKey = GlobalKey<FormState>();
  final recipientController = TextEditingController();
  final positionController = TextEditingController();
  final companyController = TextEditingController();
  final bodyController = TextEditingController();
  final closingController = TextEditingController();

  @override
  void dispose() {
    recipientController.dispose();
    positionController.dispose();
    companyController.dispose();
    bodyController.dispose();
    closingController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushNamed(context, '/coverPreview', arguments: {
        'recipient': recipientController.text,
        'position': positionController.text,
        'company': companyController.text,
        'body': bodyController.text,
        'closing': closingController.text,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cover Letter Editor")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: recipientController,
                decoration: const InputDecoration(labelText: "Recipient Name"),
                validator: (value) => value!.isEmpty ? "Required" : null,
              ),
              TextFormField(
                controller: positionController,
                decoration: const InputDecoration(labelText: "Position Title"),
              ),
              TextFormField(
                controller: companyController,
                decoration: const InputDecoration(labelText: "Company Name"),
              ),
              TextFormField(
                controller: bodyController,
                decoration: const InputDecoration(labelText: "Letter Body"),
                maxLines: 6,
              ),
              TextFormField(
                controller: closingController,
                decoration:
                    const InputDecoration(labelText: "Closing/Signature"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submit,
                child: const Text("Preview Cover Letter"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
