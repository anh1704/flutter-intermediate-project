import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

// Bạn cần tạo file này để Hive biết cách lưu trữ object
// Ví dụ: `expense_model.dart` và chạy build_runner
// @HiveType(typeId: 0)
// class Expense {
//   @HiveField(0)
//   String title;
//   @HiveField(1)
//   double amount;
//   Expense({required this.title, required this.amount});
// }

class ExpenseScreen extends StatefulWidget {
  const ExpenseScreen({super.key});

  @override
  State<ExpenseScreen> createState() => _ExpenseScreenState();
}

class _ExpenseScreenState extends State<ExpenseScreen> {
  // Tạm thời dùng List<String> cho đơn giản
  // Bạn nên thay bằng Box<Expense>
  List<String> expenses = [];
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();


  void _addExpense() {
    // Đây là nơi bạn sẽ dùng Hive
    // Ví dụ: final expenseBox = Hive.box('expenses');
    // expenseBox.add(Expense(title: _titleController.text, amount: double.parse(_amountController.text)));
    setState(() {
       expenses.add("${_titleController.text}: \$${_amountController.text}");
       _titleController.clear();
       _amountController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Tracker'),
      ),
      body: Column(
        children: [
           Padding(
             padding: const EdgeInsets.all(8.0),
             child: Column(
               children: [
                 TextField(controller: _titleController, decoration: const InputDecoration(labelText: 'Expense Title')),
                 TextField(controller: _amountController, decoration: const InputDecoration(labelText: 'Amount'), keyboardType: TextInputType.number),
                 ElevatedButton(onPressed: _addExpense, child: const Text('Add Expense'))
               ],
             ),
           ),
           const Divider(),
           // Đây là nơi bạn sẽ dùng fl_chart để vẽ biểu đồ
           Container(
            height: 200,
            color: Colors.grey[200],
            child: const Center(child: Text('Chart will go here (fl_chart)')),
           ),
           const Divider(),
           Expanded(
            child: ListView.builder(
              itemCount: expenses.length,
              itemBuilder: (context, index) {
                return ListTile(title: Text(expenses[index]));
              },
            ),
           )
        ],
      ),
    );
  }
}