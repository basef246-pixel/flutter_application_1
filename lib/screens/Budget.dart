import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

class Budget extends StatelessWidget {
  const Budget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Budget Planning',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      backgroundColor: Colors.white,
      body: const Center(
        child: Text(
          'No budgets found.',
          style: TextStyle(fontSize: 16, color: Colors.black54),
        ),
      ),
      floatingActionButton: InkWell(
        onTap: () => showBudgetDialog(context),
        child: Container(
          height: 45,
          width: 110,
          decoration: BoxDecoration(
            color: Colors.indigo,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text('+ Add Budget', style: TextStyle(color: Colors.white)),
          ),
        ),
      ),
    );
  }

  void showBudgetDialog(BuildContext context) {
    final sourceController = TextEditingController();
    final amountController = TextEditingController();
    final cateController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text('Add Expense'),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Category',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 4),
              TextFormField(
                controller: cateController,
                decoration: InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              Text(
                'Budget',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 4),
              TextFormField(
                controller: sourceController,
                decoration: InputDecoration(
                  labelText: 'Budget',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              Text(
                'Spend',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 4),
              TextFormField(
                controller: amountController,
                cursorColor: Colors.indigo,
                decoration: InputDecoration(
                  hint: Text('Spend'),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.indigo),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.grey.withValues(alpha: 0.15),
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text('Cancel'),
                ),
                InkWell(
                  onTap: () => addBudget(
                    sourceController.text,
                    amountController.text,
                    context,
                    cateController.text,
                  ),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.indigo,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text('Save', style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  void addBudget(
    String title,
    String amount,
    BuildContext context,
    String cate,
  ) async {
    try {
      Uuid uuid = Uuid();
      await FirebaseFirestore.instance.collection('budget').doc(uuid.v4()).set({
        'budget': title,
        'spend': amount,
        'category': cate,
        'id': uuid.v4(),
        'createdAt': DateTime.now(),
      });
      Navigator.pop(context);
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
