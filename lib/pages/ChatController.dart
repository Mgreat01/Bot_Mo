import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../business/services/chat/chat_service.dart';
import 'chat_state.dart';

final chatControllerProvider = StateNotifierProvider<ChatController, ChatState>((ref) {
  final chatService = ref.watch(chatServiceProvider); // à configurer avec getIt ou Provider
  return ChatController(chatService);
});

class ChatController extends StateNotifier<ChatState> {
  final ChatService _chatService;

  ChatController(this._chatService) : super(ChatState()) {
    loadSuggestedTopics();
  }

  Future<void> loadSuggestedTopics() async {
    try {
      final topics = await _chatService.getSuggestedTopics();
      state = state.copyWith(suggestedTopics: topics);
    } catch (e) {
      print("Erreur récupération topics: $e");
    }
  }

  Future<void> sendMessage(String content) async {
    final userMessage = ChatMessage(
      sender: 'user',
      content: content,
      timestamp: DateTime.now(),
    );
    state = state.copyWith(messages: [...state.messages, userMessage], isLoading: true);

    try {
      final botMessage = await _chatService.sendMessage(content);
      state = state.copyWith(
        messages: [...state.messages, userMessage, botMessage],
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false);
      print("Erreur envoi message: $e");
    }
  }
}
