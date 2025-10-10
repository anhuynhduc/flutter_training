import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:project1/api/api_service.dart';
import 'package:project1/components/loading.dart';
import 'package:project1/components/postCard.dart';
import 'package:project1/pages/postFormPage.dart';

class RequestsPage extends StatefulWidget {
  const RequestsPage({Key? key}) : super(key: key);

  @override
  _RequestsPageState createState() => _RequestsPageState();
}

class _RequestsPageState extends State<RequestsPage> {
  final ApiService _apiService = ApiService();
  List<dynamic> _posts = [];
  bool _isLoading = false;
  bool _isLoadingMore = false;
  String _error = '';
  String _success = '';
  int _page = 1;
  final int _limit = 10;

  void _fetchPosts({bool loadMore = false}) async {
    if (_isLoading || _isLoadingMore) return;

    setState(() {
      if (loadMore) {
        _isLoadingMore = true;
      } else {
        _isLoading = true;
        _page = 1;
      }
      _error = '';
      _success = '';
    });

    try {
      if (!loadMore) {
        await Future.delayed(const Duration(seconds: 1));
      }
      final posts = await _apiService.fetchData(
        '/posts?_page=$_page&_limit=$_limit',
      );
      setState(() {
        if (loadMore) {
          _posts.addAll(posts);
          _page++;
        } else {
          _posts = posts;
        }
        _isLoading = false;
        _isLoadingMore = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
        _isLoadingMore = false;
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

  void _navigateToForm({
    Map<String, dynamic>? post,
    bool isEditMode = false,
  }) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PostFormPage(post: post, isEditMode: isEditMode),
      ),
    );
    if (result != null && result is Map<String, dynamic>) {
      setState(() {
        if (isEditMode) {
          final index = _posts.indexWhere((p) => p['id'] == post!['id']);
          if (index != -1) {
            _posts[index] = result;
          }
        } else {
          _posts.insert(0, result);
        }
        _success = isEditMode
            ? 'Post updated successfully'
            : 'Post created successfully';
      });
    }
  }

  void _deletePost(int id) async {
    setState(() {
      _isLoading = true;
      _error = '';
      _success = '';
    });
    try {
      await _apiService.deleteData('/posts/$id');
      setState(() {
        _posts.removeWhere((post) => post['id'] == id); 
        _success = 'Post deleted successfully';
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Post deleted successfully"),
          backgroundColor: Color(0xFFFF6B6B),
          duration: Duration(seconds: 2),
        ),
      );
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
  void initState() {
    super.initState();
    _fetchPosts();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: Colors.white,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 32.0, 16.0, 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => _fetchPosts(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFFF6B6B),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                    child: const Text(
                      'Refresh Posts',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton(
                    onPressed: () => _navigateToForm(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFFF6B6B),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                    child: const Text(
                      'Create Post',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (_error.isNotEmpty)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(_error, style: const TextStyle(color: Colors.red)),
              ),
            if (_success.isNotEmpty)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  _success,
                  style: const TextStyle(color: Colors.green),
                ),
              ),
            Expanded(
              child: _isLoading
                  ? const LoadingAnimation()
                  : ListView.builder(
                      itemCount:
                          _posts.length + (_posts.length >= _limit ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == _posts.length) {
                          return Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: ElevatedButton(
                              onPressed: () => _fetchPosts(loadMore: true),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFFFF6B6B),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                              ),
                              child: _isLoadingMore
                                  ? const SpinKitThreeBounce(
                                      color: Colors.white,
                                      size: 20.0,
                                    )
                                  : const Text('Load More', style: TextStyle(color: Colors.white),),
                            ),
                          );
                        }
                        final post = _posts[index];
                        return PostCard(
                          post: post,
                          onEdit: () =>
                              _navigateToForm(post: post, isEditMode: true),
                          onDelete: () => _deletePost(post['id']),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
