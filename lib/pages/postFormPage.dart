import 'package:flutter/material.dart';
import 'package:project1/api/api_service.dart';

class PostFormPage extends StatefulWidget {
  final Map<String, dynamic>? post;
  final bool isEditMode;

  const PostFormPage({Key? key, this.post, this.isEditMode = false}) : super(key: key);

  @override
  _PostFormPageState createState() => _PostFormPageState();
}

class _PostFormPageState extends State<PostFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();
  final _userIdController = TextEditingController();
  final ApiService _apiService = ApiService();
  bool _isLoading = false;
  String _error = '';

  @override
  void initState() {
    super.initState();
    if (widget.isEditMode && widget.post != null) {
      _titleController.text = widget.post!['title'] ?? '';
      _bodyController.text = widget.post!['body'] ?? '';
      _userIdController.text = widget.post!['userId']?.toString() ?? '1';
    } else {
      _userIdController.text = '1';
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
      _error = '';
    });

    final data = {
      'title': _titleController.text,
      'body': _bodyController.text,
      'userId': int.parse(_userIdController.text),
    };

    try {
      if (widget.isEditMode) {
        final updatedPost = await _apiService.updateData('/posts/${widget.post!['id']}', data);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Post updated successfully"),
            backgroundColor: Color(0xFFFF6B6B),
            duration: Duration(seconds: 2),
          ),
        );
        Navigator.pop(context, updatedPost);
      } else {
        final newPost = await _apiService.createData('/posts', data);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Post created successfully"),
            backgroundColor: Color(0xFFFF6B6B),
            duration: Duration(seconds: 2),
          ),
        );
        Navigator.pop(context, newPost); 
      }
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error: $e"),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    _userIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEditMode ? 'Edit Post' : 'Create Post', style: TextStyle(color: Colors.white),),
        backgroundColor: Color(0xFFFF6B6B),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value!.isEmpty ? 'Enter a title' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _bodyController,
                decoration: const InputDecoration(
                  labelText: 'Body',
                  border: OutlineInputBorder(),
                ),
                maxLines: 4,
                validator: (value) => value!.isEmpty ? 'Enter body text' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _userIdController,
                decoration: const InputDecoration(
                  labelText: 'User ID',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty || int.tryParse(value) == null ? 'Enter a valid User ID' : null,
              ),
              const SizedBox(height: 16),
              if (_isLoading) const CircularProgressIndicator(),
              if (_error.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Text(_error, style: const TextStyle(color: Colors.red)),
                ),
              ElevatedButton(
                onPressed: _isLoading ? null : _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFFF6B6B),
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                ),
                child: Text(widget.isEditMode ? 'Update Post' : 'Create Post', style: TextStyle(color: Colors.white),
              ),
          )],
          ),
        ),
      ),
    );
  }
}