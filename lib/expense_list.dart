import 'package:expense_tracker/theme/color.dart';
import 'package:flutter/material.dart';
import 'database_helper.dart';
import 'add_expense.dart';

class ExpenseList extends StatefulWidget {

  final Function toggleTheme;
  final bool darkMode;

  ExpenseList({required this.toggleTheme, required this.darkMode});

  @override
  _ExpenseListState createState() => _ExpenseListState();
}

class _ExpenseListState extends State<ExpenseList> {

  List<Map<String, dynamic>> expenses = [];
  double total = 0;

  @override
  void initState() {
    super.initState();
    loadExpenses();
  }

  loadExpenses() async {

    final data = await DatabaseHelper.instance.queryAll();

    double sum = 0;

    for (var e in data) {
      sum += e["amount"];
    }

    setState(() {
      expenses = data;
      total = sum;
    });
  }

  deleteExpense(int id) async {
    await DatabaseHelper.instance.delete(id);
    loadExpenses();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Expense Tracker"),
        centerTitle: true,

        actions: [

          Row(
            children: [

              Icon(Icons.dark_mode),

              Switch(
                value: widget.darkMode,
                onChanged: (value) {
                  widget.toggleTheme();

                },
              ),

            ],
          )

        ],

      ),

      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () async {

          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddExpense(),
            ),
          );

          loadExpenses();
        },
      ),

      body: Stack(
    children: [

    Positioned.fill(
    child: Image.asset(
    Theme.of(context).brightness == Brightness.dark
        ? "assets/images/dg.jpg"
        : "assets/images/lg.jpg",
    fit: BoxFit.cover,
    ),
    ),

    Column(
    children: [

    Container(
    margin: EdgeInsets.all(15),
    padding: EdgeInsets.all(20),
    width: double.infinity,
    decoration: BoxDecoration(
    color: Theme.of(context).cardColor.withOpacity(0.9),
    borderRadius: BorderRadius.circular(15),
    ),
    child: Column(
    children: [

    Text(
    "Total Expense",
    style: TextStyle(fontSize: 16),
    ),

    SizedBox(height: 5),

    Text(
    "₹ $total",
    style: TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    ),
    )

    ],
    ),
    ),

    Expanded(
    child: expenses.isEmpty
    ? Center(child: Text("No Expenses Added"))
        : ListView.builder(
    itemCount: expenses.length,
    itemBuilder: (context, index) {

    return Card(
    margin: EdgeInsets.symmetric(horizontal: 15, vertical: 6),

    child: ListTile(
    leading: CircleAvatar(
    child: Icon(Icons.attach_money_outlined),
    ),

    title: Text(expenses[index]["title"]),

    trailing: Row(
    mainAxisSize: MainAxisSize.min,
    children: [

    Text("₹${expenses[index]["amount"]}"),

    IconButton(
    icon: Icon(Icons.delete, color: Colors.red),
    onPressed: () {
    deleteExpense(expenses[index]["id"]);
    },
    )

    ],
    ),
    ),
    );
    },
    ),
    )

    ],
    )

    ],
    )

    );
  }
}