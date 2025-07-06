import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddVideoPage extends StatefulWidget {
  const AddVideoPage({Key? key}) : super(key: key);

  @override
  State<AddVideoPage> createState() => _AddVideoPageState();
}

class _AddVideoPageState extends State<AddVideoPage> {
  final _formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final descController = TextEditingController();
  final videoUrlController = TextEditingController();
  final thumbnailUrlController = TextEditingController();
  final tagsController = TextEditingController();

  String? selectedSubjectId;
  String? selectedChapterId;
  bool isPaid = false;

  List<DocumentSnapshot> subjects = [];
  List<DocumentSnapshot> chapters = [];

  @override
  void initState() {
    super.initState();
    fetchSubjects();
  }

  Future<void> fetchSubjects() async {
    final snap = await FirebaseFirestore.instance.collection('subjects').get();
    setState(() {
      subjects = snap.docs;
    });
  }

  Future<void> fetchChapters(String subjectId) async {
    final snap = await FirebaseFirestore.instance
        .collection('chapters')
        .where('subjectId', isEqualTo: subjectId)
        .get();
    setState(() {
      chapters = snap.docs;
      selectedChapterId = null;
    });
  }

  Future<void> submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (selectedSubjectId == null || selectedChapterId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select subject and chapter')),
      );
      return;
    }

    final tags = tagsController.text
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    final data = {
      'title': titleController.text.trim(),
      'description': descController.text.trim(),
      'videoUrl': videoUrlController.text.trim(),
      'thumbnailUrl': thumbnailUrlController.text.trim(),
      'tags': tags,
      'isPaid': isPaid,
      'subjectId': selectedSubjectId,
      'chapterId': selectedChapterId,
      'createdAt': FieldValue.serverTimestamp(),
    };

    await FirebaseFirestore.instance.collection('videos').add(data);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Video added successfully')),
    );

    _formKey.currentState!.reset();
    titleController.clear();
    descController.clear();
    videoUrlController.clear();
    thumbnailUrlController.clear();
    tagsController.clear();
    setState(() {
      selectedSubjectId = null;
      selectedChapterId = null;
      chapters = [];
      isPaid = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Video')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Video Title'),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: descController,
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 3,
              ),
              TextFormField(
                controller: videoUrlController,
                decoration: const InputDecoration(labelText: 'Video URL'),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: thumbnailUrlController,
                decoration: const InputDecoration(labelText: 'Thumbnail URL'),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: tagsController,
                decoration:
                const InputDecoration(labelText: 'Tags (comma separated)'),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'Subject'),
                value: selectedSubjectId,
                items: subjects
                    .map((doc) => DropdownMenuItem<String>(
                  value: doc.id,
                  child: Text(doc['title']),
                ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedSubjectId = value;
                    selectedChapterId = null;
                    chapters = [];
                  });
                  if (value != null) {
                    fetchChapters(value);
                  }
                },
                validator: (v) =>
                v == null ? 'Please select a subject' : null,
              ),
              if (chapters.isNotEmpty)
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(labelText: 'Chapter'),
                  value: selectedChapterId,
                  items: chapters
                      .map((doc) => DropdownMenuItem<String>(
                    value: doc.id,
                    child: Text(doc['title']),
                  ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedChapterId = value;
                    });
                  },
                  validator: (v) =>
                  v == null ? 'Please select a chapter' : null,
                ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Checkbox(
                    value: isPaid,
                    onChanged: (value) {
                      setState(() {
                        isPaid = value ?? false;
                      });
                    },
                  ),
                  const Text("Is Paid?"),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: submit,
                child: const Text('Add Video'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
