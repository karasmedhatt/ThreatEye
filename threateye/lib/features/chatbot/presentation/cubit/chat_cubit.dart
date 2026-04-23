import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/chat_message_entity.dart';
import '../../domain/usecases/send_message_usecase.dart';
import '../../data/models/chat_message_model.dart';
import 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final SendMessageUseCase sendMessageUseCase;
  final List<ChatMessageEntity> _messages = [];

  ChatCubit({required this.sendMessageUseCase}) : super(ChatInitial());

  Future<void> sendMessage(String text) async {
    // Add user message immediately
    _messages.add(ChatMessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      isUser: true,
    ));

    // Emit Sending so UI shows user message + thinking indicator
    emit(ChatSending(List.from(_messages)));

    try {
      final botReply = await sendMessageUseCase(text);
      _messages.add(botReply);
      emit(ChatLoaded(List.from(_messages)));
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }
}
