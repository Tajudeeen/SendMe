// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';

class ClientMessagesPage extends StatelessWidget {
  const ClientMessagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SendmeColors.bg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: SendmeColors.bg,
        centerTitle: false,
        title: const Text(
          'messages',
          style: TextStyle(
            color: SendmeColors.primary,
            fontWeight: FontWeight.w700,
            fontSize: 22,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: SendmeColors.primary),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          _searchBar(),
          Expanded(child: _messagesList()),
        ],
      ),
    );
  }

  // ---------- SEARCH ----------
  Widget _searchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'search conversations',
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: SendmeColors.card,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  // ---------- LIST ----------
  Widget _messagesList() {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      itemCount: 6,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        return _messageCard(
          name: 'tasker ${index + 1}',
          message: 'hello, i’m available for your task',
          time: '2m',
          unread: index == 0 || index == 2,
        );
      },
    );
  }

  // ---------- MESSAGE CARD ----------
  Widget _messageCard({
    required String name,
    required String message,
    required String time,
    bool unread = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: SendmeColors.card,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          _avatar(),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: TextStyle(
                          fontWeight: unread
                              ? FontWeight.w700
                              : FontWeight.w600,
                          fontSize: 15,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      time,
                      style: const TextStyle(
                        fontSize: 12,
                        color: SendmeColors.textMuted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  message,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: unread
                        ? SendmeColors.primary
                        : SendmeColors.textMuted,
                    fontWeight: unread ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          if (unread) ...[
            const SizedBox(width: 10),
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: SendmeColors.accent,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _avatar() {
    return CircleAvatar(
      radius: 26,
      backgroundColor: SendmeColors.primary.withOpacity(0.08),
      child: const Icon(Icons.person, color: SendmeColors.primary),
    );
  }
}
