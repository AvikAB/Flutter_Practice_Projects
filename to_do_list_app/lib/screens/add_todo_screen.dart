import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:to_do_list_app/provider/todo_provider.dart';

class AddTodoScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<AddTodoScreen> createState() => _AddTodoScreenState();
}

class _AddTodoScreenState extends State<AddTodoScreen> {
  String taskText = '';
  String selectedPriority = 'Low';

  // The options for the dropdown
  final List<String> options = ['Low', 'Medium', 'High'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add New Task'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'Task Name',
                border: OutlineInputBorder(),
              ),
              autofocus: true,
              onChanged: (value) {   // capture the user's text without a controller
                taskText = value;
              }
            ),

            SizedBox(height: 20),

            DropdownButtonFormField(
              initialValue: selectedPriority,
              decoration: InputDecoration(
                labelText: 'Priority',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.priority_high),
              ), 

              // the list of item to show
              items: options.map((String priority){
                return DropdownMenuItem<String>(
                  value: priority,
                  child: Text(priority),
                );
              }).toList(),
              
              // after user select an item
              onChanged: (newVal){
                if(newVal!=null) {
                  selectedPriority = newVal;
                }
              },
            ),

            SizedBox(height: 20),

            ElevatedButton(
              // save works here
              onPressed: (){
                if(taskText.isNotEmpty){
                  // update your todo provider
                  context.read<TodoProvider>().addToList(taskText, selectedPriority);
                  Navigator.pop(context);
                }
              }, 
              child: Text('Save Task'),
            )
          ],
        ),
      )
    );
  }
}