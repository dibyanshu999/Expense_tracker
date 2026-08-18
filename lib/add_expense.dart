import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'database_helper.dart';

class AddExpense extends StatefulWidget {
  @override
  _AddExpenseState createState() => _AddExpenseState();
}

class _AddExpenseState extends State<AddExpense> {

  final titleController = TextEditingController();
  final amountController = TextEditingController();

  DateTime selectedDate = DateTime.now();

  addExpense() async {

    await DatabaseHelper.instance.insert({

      "title": titleController.text,
      "amount": double.parse(amountController.text),
      "category": "General",
      "date": DateFormat("yyyy-MM-dd").format(selectedDate)

    });

    Navigator.pop(context);
  }

  pickDate() async {

    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if(picked != null){
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Add Expense"),
        backgroundColor: Colors.deepPurple,
      ),

      body: Padding(

        padding: EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: "Title",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height:15),

            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Amount",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height:15),

            Row(
              children: [

                Text(
                  DateFormat("yyyy-MM-dd").format(selectedDate),
                  style: TextStyle(fontSize:16),
                ),

                Spacer(),

                ElevatedButton(
                  onPressed: pickDate,
                  child: Text("Pick Date"),
                )

              ],
            ),

            SizedBox(height:25),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: EdgeInsets.all(15)
                ),
                onPressed: addExpense,
                child: Text("Save Expense"),
              ),
            )

          ],

        ),

      ),

    );
  }
}