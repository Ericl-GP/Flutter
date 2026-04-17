import 'package:flutter/material.dart';
import '../data/post_model.dart';
import '../services/post_service.dart';

class PostFormScreen extends StatefulWidget {
  final Post? post;
  PostFormScreen({this.post});

  @override
  _PostFormScreenState createState() => _PostFormScreenState();
}

class _PostFormScreenState extends State<PostFormScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  final _postService = PostService();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.post != null) {
      _titleController.text = widget.post!.title;
      _contentController.text = widget.post!.content;
    }
  }

  void _save() async {
    setState(() => _isLoading = true);
    final post = Post(
      id: widget.post?.id,
      title: _titleController.text,
      content: _contentController.text,
    );
    if (await _postService.savePost(post)) {
      Navigator.pop(context, true);
    } else {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.post == null ? 'Novo Post' : 'Editar Post'),
      ),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(labelText: 'Título'),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _contentController,
              decoration: InputDecoration(labelText: 'Conteúdo'),
              maxLines: 5,
            ),
            SizedBox(height: 30),
            _isLoading
                ? CircularProgressIndicator()
                : ElevatedButton(onPressed: _save, child: Text('Salvar Post')),
          ],
        ),
      ),
    );
  }
}


