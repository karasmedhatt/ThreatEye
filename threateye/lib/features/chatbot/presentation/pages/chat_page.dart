import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/chatbot_repository_impl.dart';
import '../../domain/usecases/send_message_usecase.dart';
import '../cubit/chat_cubit.dart';
import '../cubit/chat_state.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late final ChatCubit _cubit;

  static const List<String> _suggestedPrompts = [
    'What is a DDoS attack and how do I prevent it?',
    'How do I respond to an unauthorized access alert?',
    'Explain brute force attacks and mitigation steps.',
  ];

  @override
  void initState() {
    super.initState();
    _cubit = ChatCubit(
      sendMessageUseCase: SendMessageUseCase(ChatbotRepositoryImpl()),
    );

    // Auto-send initialPrompt after first frame if provided via route argument
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final initialPrompt =
          ModalRoute.of(context)?.settings.arguments as String?;
      if (initialPrompt != null && initialPrompt.isNotEmpty) {
        _cubit.sendMessage(initialPrompt);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    _cubit.close();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('AI Assistant'),
        ),
        body: Column(
          children: [
            Expanded(
              child: BlocConsumer<ChatCubit, ChatState>(
                listener: (context, state) {
                  if (state is ChatSending || state is ChatLoaded) {
                    _scrollToBottom();
                  }
                },
                builder: (context, state) {
                  final messages = switch (state) {
                    ChatSending s => s.messages,
                    ChatLoaded s => s.messages,
                    _ => <dynamic>[],
                  };

                  if (messages.isEmpty) {
                    return _buildEmptyState(context);
                  }

                  return ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(12),
                    itemCount:
                        messages.length + (state is ChatSending ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (state is ChatSending && index == messages.length) {
                        return _buildTypingIndicator();
                      }
                      final msg = messages[index];
                      return _buildMessageBubble(
                        text: msg.text,
                        isUser: msg.isUser,
                      );
                    },
                  );
                },
              ),
            ),
            BlocBuilder<ChatCubit, ChatState>(
              builder: (context, state) {
                final isSending = state is ChatSending;
                return SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8.0, vertical: 6.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _controller,
                            enabled: !isSending,
                            decoration: const InputDecoration(
                              hintText: 'Type your question...',
                              border: OutlineInputBorder(),
                            ),
                            onSubmitted: isSending
                                ? null
                                : (text) => _sendMessage(context, text),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          onPressed: isSending
                              ? null
                              : () =>
                                  _sendMessage(context, _controller.text),
                          icon: const Icon(Icons.send),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _sendMessage(BuildContext context, String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    _controller.clear();
    context.read<ChatCubit>().sendMessage(trimmed);
  }

  Widget _buildEmptyState(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.smart_toy_outlined, size: 64, color: Colors.grey),
          const SizedBox(height: 16),
          const Text(
            'ThreatEye AI Assistant',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            _greeting(),
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Suggested questions:',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 12),
          ..._suggestedPrompts.map(
            (prompt) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: ActionChip(
                avatar: const Icon(Icons.arrow_forward_ios, size: 12),
                label: Text(prompt),
                onPressed: () => _sendMessage(context, prompt),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good morning! Ask me anything about cybersecurity threats or incidents.';
    } else if (hour < 17) {
      return 'Good afternoon! Ask me anything about cybersecurity threats or incidents.';
    } else {
      return 'Good evening! Ask me anything about cybersecurity threats or incidents.';
    }
  }

  Widget _buildMessageBubble({required String text, required bool isUser}) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: isUser ? Colors.blueAccent : Colors.grey.shade800,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          text,
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.grey.shade800,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Text(
          '...',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
