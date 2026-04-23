import 'package:dio/dio.dart';
import '../../domain/entities/chat_message_entity.dart';
import '../../domain/repositories/chatbot_repository.dart';
import '../models/chat_message_model.dart';

class ChatbotRepositoryImpl implements ChatbotRepository {
  final Dio _dio = Dio();

  static const String _apiKey = 'AIzaSyDPoKhBBrQPE8776sXM5l2PgCAWUtd35Mo';
  static const String _endpoint =
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent';

  @override
  Future<ChatMessageEntity> sendMessage(String userMessage) async {
    try {
      final response = await _dio.post(
        '$_endpoint?key=$_apiKey',
        data: {
          'contents': [
            {
              'parts': [
                {'text': userMessage},
              ],
            },
          ],
        },
      );

      final text = response.data['candidates'][0]['content']['parts'][0]['text']
          as String;

      return ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text: text,
        isUser: false,
      );
    } catch (e) {
      return ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text: 'Sorry, I could not process your request. Please try again.',
        isUser: false,
      );
    }
  }
}
