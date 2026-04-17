import 'dart:convert';
import 'package:http/http.dart' as http;
import '../data/post_model.dart';
import '../utils/constants.dart';
import 'auth_service.dart';

class PostService {
  final _authService = AuthService();

  Future<List<Post>> getPosts({String? query}) async {
    final token = await _authService.getToken();
    String url = '${ApiConstants.baseUrl}/posts';
    if (query != null && query.isNotEmpty) url += '?search=$query';

    final response = await http.get(
      Uri.parse(url),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );

    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((data) => Post.fromJson(data)).toList();
    }
    return [];
  }

  Future<bool> savePost(Post post) async {
    final token = await _authService.getToken();
    final isUpdate = post.id != null;
    final url = isUpdate
        ? '${ApiConstants.baseUrl}/posts/${post.id}'
        : '${ApiConstants.baseUrl}/posts';

    final response = await (isUpdate ? http.put : http.post)(
      Uri.parse(url),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode(post.toJson()),
    );
    return response.statusCode == 200 || response.statusCode == 201;
  }

  Future<bool> deletePost(int id) async {
    final token = await _authService.getToken();
    final response = await http.delete(
      Uri.parse('${ApiConstants.baseUrl}/posts/$id'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );
    return response.statusCode == 200 || response.statusCode == 204;
  }
}


