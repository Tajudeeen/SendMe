import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';
import 'package:send_me/screens/tasker/widget/balance_row.dart';

Widget balanceCard() {
  double totalEarnings = 210000;
  double escrowBalance = 45000;
  double availableBalance = 165000;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: SendmeColors.sendmeGradient,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          balanceRow('total earned', totalEarnings),
          const SizedBox(height: 10),
          balanceRow('in escrow', escrowBalance),
          const Divider(color: Colors.white30),
          balanceRow('available to withdraw', availableBalance, bold: true),
        ],
      ),
    );
  }