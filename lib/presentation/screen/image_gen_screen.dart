import 'package:ai_chatbot/presentation/screen/widget/chat_input_field.dart';
import 'package:ai_chatbot/presentation/screen/widget/empty_image_gen.dart';
import 'package:ai_chatbot/presentation/screen/widget/image_message_bubble.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../../core/constans/app_colors.dart';
import '../../core/constans/app_strings.dart';
import '../provider/image_gen_provider.dart';

class ImageGenScreen extends StatefulWidget {
  const ImageGenScreen({super.key});

  @override
  State<ImageGenScreen> createState() => _ImageGenScreenState();
}

class _ImageGenScreenState extends State<ImageGenScreen> {
  final ScrollController _scrollController = ScrollController();

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Row(
          spacing: 12,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: 36,
              width: 36,
              decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
              child: Icon(Icons.smart_toy_outlined, size: 22),
            ),
            Text(
              AppStrings.appName,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            Row(
              children: [
                Container(
                  height: 8,
                  width: 8,
                  decoration: BoxDecoration(
                    color: Colors.greenAccent,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  'Online',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Consumer<ImageGenProvider>(
        builder: (context, provider, child) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Expanded(
                  child: provider.messages.isEmpty && !provider.isLoading
                      ? EmptyImageGen()
                      : ListView.builder(
                          controller: _scrollController,
                          shrinkWrap: true,
                          itemCount: provider.messages.length,
                          itemBuilder: (context, index) {
                            final image = provider.messages[index];
                            return ImageMessageBubble(
                              message: provider.messages[index],
                            );
                          },
                        ),
                ),
                ChatInputField(
                  onSend: provider.generateImage,
                  isLoading: provider.isLoading,
                  hintText: AppStrings.imageGenInputHint,
                  sendIcon: Icons.auto_awesome,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
