import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  final List<String> history;
   final VoidCallback onClear;
  const HistoryPage({super.key, required this.history,
  required this.onClear});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: const Text("History"), 
        centerTitle: true,
        actions: [IconButton(onPressed: (
        ){
          onClear();
          Navigator.pop(context);
        }, icon: Icon(Icons.delete_outline))],),
        
        body: history.isEmpty
            ? const Center(
                child: Text("No history yet",
                 style: TextStyle(fontSize: 30)),
              )
            : ListView.builder(
                itemCount: history.length,
                itemBuilder: (context, index) {
                  final entry = history[index];
                  final expression = entry.split(" = ").first;
                  return ListTile(
                    title: Text(entry,),
                    onTap: () => Navigator.pop(context, expression),
                  );
                },
              ),
      ),
    );
  }
}