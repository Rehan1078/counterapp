import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/api_provider.dart';


class ChatScreen extends StatelessWidget {
  ChatScreen({super.key});

  final TextEditingController promptController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final chat = Provider.of<ChatProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("OpenRouter API Test"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),

        child: Column(
          children: [

            /// INPUT FIELD
            TextField(
              controller: promptController,
              decoration: InputDecoration(
                hintText: "Ask something...",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            /// BUTTON
            ElevatedButton(
              onPressed: () {
                if (promptController.text.trim().isNotEmpty) {
                  chat.fetchResponse(promptController.text.trim());
                }
              },
              child: const Text("Send"),
            ),

            const SizedBox(height: 20),

            /// RESPONSE AREA
            Expanded(
              child: chat.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey.shade200,
                ),
                child: SingleChildScrollView(
                  child: Text(
                    chat.responseText.isEmpty
                        ? "No response yet..."
                        : chat.responseText,
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
