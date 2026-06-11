import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:careeros_mobile/features/career_twin/data/models/chat_message_model.dart';
import 'package:careeros_mobile/features/career_twin/presentation/providers/ai_chat_notifier.dart';

abstract final class _C {
  static const Color cyan = Color(0xFF00D4FF);
  static const Color purple = Color(0xFF7C3AED);
  static const Color textHi = Color(0xFFEAF0FF);
  static const Color textMid = Color(0xFF8898B8);
  static const Color bg = Color(0xFF070B18);
}

class CareerAdvisorPanel extends ConsumerStatefulWidget {
  final bool isExpanded;
  final VoidCallback onClose;

  const CareerAdvisorPanel({
    super.key,
    required this.isExpanded,
    required this.onClose,
  });

  @override
  ConsumerState<CareerAdvisorPanel> createState() => _CareerAdvisorPanelState();
}

class _CareerAdvisorPanelState extends ConsumerState<CareerAdvisorPanel> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    ref.read(aiChatNotifierProvider.notifier).sendMessage(text);
    _controller.clear();

    // Scroll to bottom after sending
    Future.delayed(const Duration(milliseconds: 300), () {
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
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final messagesAsync = ref.watch(aiChatNotifierProvider);
    final messages = messagesAsync.valueOrNull ?? [];

    // Auto-scroll when new messages arrive
    ref.listen<AsyncValue<List<ChatMessageModel>>>(aiChatNotifierProvider, (_, __) {
      Future.delayed(const Duration(milliseconds: 100), () {
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
      });
    });

    final screenHeight = MediaQuery.of(context).size.height;
    final panelHeight = screenHeight * 0.65;

    return AnimatedPositioned(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOutCubic,
      bottom: widget.isExpanded ? 0 : -panelHeight,
      left: 0,
      right: 0,
      height: panelHeight,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            decoration: BoxDecoration(
              color: _C.bg.withOpacity(0.7),
              border: Border(
                top: BorderSide(color: Colors.white.withOpacity(0.1), width: 1.5),
              ),
            ),
            child: Column(
              children: [
                // Header
                _buildHeader(),
                
                // Chat History
                Expanded(
                  child: ListView.separated(
                    controller: _scrollController,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    physics: const BouncingScrollPhysics(),
                    itemCount: messages.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final msg = messages[index];
                      return _ChatBubble(message: msg);
                    },
                  ),
                ),

                // Input Field
                _buildInputArea(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.white.withOpacity(0.05))),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(colors: [_C.cyan, _C.purple]),
            ),
            child: const Icon(Icons.auto_awesome, color: Colors.white, size: 16),
          ),
          const SizedBox(width: 12),
          const Text(
            'CareerOS Agent',
            style: TextStyle(
              color: _C.textHi,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.keyboard_arrow_down, color: _C.textMid),
            onPressed: widget.onClose,
          ),
        ],
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 16,
        bottom: 16 + MediaQuery.of(context).padding.bottom,
      ),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.2),
        border: Border(top: BorderSide(color: Colors.white.withOpacity(0.05))),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.white.withOpacity(0.1)),
              ),
              child: TextField(
                controller: _controller,
                style: const TextStyle(color: _C.textHi, fontSize: 14),
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _sendMessage(),
                decoration: const InputDecoration(
                  hintText: 'Ask about your readiness...',
                  hintStyle: TextStyle(color: _C.textMid, fontSize: 14),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: _sendMessage,
            child: Container(
              height: 48,
              width: 48,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: [_C.cyan, _C.purple]),
              ),
              child: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  final ChatMessageModel message;

  const _ChatBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final isUser = message.sender == 'user';
    final isFailed = message.syncStatus == SyncStatus.failed;
    final isPending = message.syncStatus == SyncStatus.pending;

    // Special styling for the system error bubble
    if (!isUser && isFailed) {
      return Align(
        alignment: Alignment.center,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.redAccent.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.redAccent.withOpacity(0.3)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, color: Colors.redAccent, size: 16),
              const SizedBox(width: 8),
              Text(
                message.text,
                style: const TextStyle(color: Colors.redAccent, fontSize: 13),
              ),
            ],
          ),
        ),
      );
    }
    
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isUser 
              ? (isFailed ? Colors.redAccent.withOpacity(0.15) : _C.cyan.withOpacity(0.15))
              : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isUser ? 16 : 4),
            bottomRight: Radius.circular(isUser ? 4 : 16),
          ),
          border: Border.all(
            color: isUser 
                ? (isFailed ? Colors.redAccent.withOpacity(0.3) : _C.cyan.withOpacity(0.3))
                : Colors.white.withOpacity(0.1),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Flexible(
              child: Text(
                message.text,
                style: TextStyle(
                  color: isUser 
                      ? (isFailed ? Colors.redAccent : Colors.white) 
                      : _C.textHi,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ),
            if (isUser) ...[
              const SizedBox(width: 6),
              if (isPending)
                const SizedBox(
                  width: 10,
                  height: 10,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: _C.cyan,
                  ),
                )
              else if (isFailed)
                const Icon(Icons.warning_amber_rounded, color: Colors.redAccent, size: 14)
              else
                Icon(Icons.check_circle_outline, color: _C.cyan.withOpacity(0.5), size: 14),
            ],
          ],
        ),
      ),
    );
  }
}
