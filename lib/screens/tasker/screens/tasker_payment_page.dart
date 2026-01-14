import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';
import 'package:send_me/component/my_button.dart';
import 'package:send_me/screens/tasker/widget/balance_card.dart';
import 'package:send_me/screens/tasker/widget/task_earning_lists.dart';

class TaskerPaymentPage extends StatefulWidget {
  const TaskerPaymentPage({super.key});

  @override
  State<TaskerPaymentPage> createState() => _TaskerPaymentPageState();
}

class _TaskerPaymentPageState extends State<TaskerPaymentPage> {
  double availableBalance = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SendmeColors.bg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: SendmeColors.bg,
        centerTitle: true,
        title: const Text(
          'earnings',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            balanceCard(),
            const SizedBox(height: 24),
            _withdrawButton(),
            const SizedBox(height: 30),
            taskEarningsList(),
          ],
        ),
      ),
    );
  }

  Widget _withdrawButton() {
    return MyButton(
      text: 'withdraw funds',
      onTap: availableBalance > 0
          ? () {
              // Handle withdrawal logic here
            }
          : null,
    );
  }
}
