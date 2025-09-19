import '../../models/chat/chat_message.dart';

abstract class ChatService {
  Future<ChatMessage> sendMessage(String message);
  Future<List<String>> getSuggestedTopics();
}
