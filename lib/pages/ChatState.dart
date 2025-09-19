import '../../business/models/chat/chat_message.dart';

class ChatState {
  final bool isLoading;
  final List<ChatMessage> messages;
  final List<String> suggestedTopics;

  ChatState({
    this.isLoading = false,
    this.messages = const [],
    this.suggestedTopics = const [],
  });

  ChatState copyWith({
    bool? isLoading,
    List<ChatMessage>? messages,
    List<String>? suggestedTopics,
  }) {
    return ChatState(
      isLoading: isLoading ?? this.isLoading,
      messages: messages ?? this.messages,
      suggestedTopics: suggestedTopics ?? this.suggestedTopics,
    );
  }
}
