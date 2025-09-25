import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../business/models/chat/chat_message.dart';
import '../../business/services/chat/chat_service.dart';
import '../../utils/env.dart';

class ChatServiceImpl implements ChatService {
  final String baseUrl = Env.n8nBaseUrl;

  @override
  Future<ChatMessage> sendMessage(String message) async {
    final response = await http.post(
      Uri.parse('$baseUrl/chatbot'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'message': message}),
    );

    if (response.statusCode == 200) {
      print(response.body);
      final data = jsonDecode(response.body);
      print(data);
      return ChatMessage.fromJson(data['message']);
    } else {
      throw Exception('Erreur serveur');
    }
  }

  @override
  Future<List<String>> getSuggestedTopics() async {
    final response = await http.get(Uri.parse('$baseUrl/chatbot/topics'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return List<String>.from(data['topics']);
    } else {
      throw Exception('Erreur serveur');
    }
  }
}
