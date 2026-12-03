import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:to_do_list_app/provider/todo_provider.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          // We will design like first will be Cover with text 'Todo List' then show all the list in the following
          children: [
            Expanded(    // 1st expanded for cover, 2nd expanded for listview of todos
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 20, 85, 197),
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(38),
                    bottomLeft: Radius.circular(38),
                  ),
                ),
                child: Center(child: Text(' MY TO-DO List', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30, color: Colors.white),),),
              ),
            ),

            Expanded(    // this is for showing all the todos list
              flex: 3,
              child: Consumer<TodoProvider>(     // watches for changes
                builder: (context, provider, child){
                  if(provider.todolist.isEmpty){
                    return Center(
                      child: Text(
                        'No Tasks yet, Add one!',
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      )
                    );
                  } else {
                    return ListView.builder(
                      itemCount: provider.todolist.length,
                      itemBuilder: (context, index){
                        final task = provider.todolist[index];

                        // checklist for tasks:
                        return ListTile(
                          leading: Icon(
                            task.isDone ? Icons.check_circle : Icons.radio_button_unchecked,
                            color: task.isDone ? Colors.green : Colors.grey,
                          ),

                          // Strikethrough if its done:
                          title: Text(
                            task.title,
                            style: TextStyle(
                              decoration: task.isDone ? TextDecoration.lineThrough : TextDecoration.none,
                              color: task.isDone ? Colors.grey : Colors.black,
                            ),
                          ),
                          subtitle: Text('Priority: ${task.priority}', style: TextStyle( color: task.isDone ? Colors.grey : Colors.blueGrey),),

                          // Tap to toggle checklist
                          onTap: (){
                            provider.toggleCompleted(index);
                          },

                          // delete:
                          trailing: IconButton(
                            onPressed: (){
                              provider.removelist(index);
                            }, 
                            icon: Icon(Icons.delete, color: Colors.red,)
                          ),
                        );
                      }
                    );
                  }
                }
              )
            )
          ],
        )
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 20, 85, 197),
        foregroundColor: Colors.white,
        onPressed: (){
          Navigator.pushNamed(context, '/add_todo');
        },
        child: Icon(Icons.add),
      ),
    );
  }
}