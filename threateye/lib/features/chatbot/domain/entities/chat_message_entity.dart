class ChatMessageEntity {
  final String id;
  final String text;
  final bool isUser;

  ChatMessageEntity({
    required this.id,
    required this.text,
    required this.isUser,
  });
}
