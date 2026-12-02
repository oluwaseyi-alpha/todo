import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:todo_firebase_app/data/todo_data.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
  
}

class _TodoScreenState extends State<TodoScreen> {
  final controller = TextEditingController();

  final list2 = <TodoModel>[];
 // int myIndex = <TodoModel> -1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("todos"),),
    body: Column(
      children: [
        TextField(controller: controller,),
        ElevatedButton(onPressed: (){
          FirebaseFirestore.instance.collection("todo").add({
            "title":controller.text,
          });
        }, child: Text("press me")),
        ElevatedButton(onPressed: (){
          FirebaseFirestore.instance.collection("todo").get().then((event){
            list2.clear();
            for(var doc in event.docs){
             // print(doc["title"]);
             list2.add(TodoModel(doc.id, doc["title"]));
            }
            setState(() {
              
            });
          }
          );
        }, child: Text("get data")),
        Expanded(
          child: ListView.builder(
            itemCount: list2.length,
            itemBuilder: (context,index){
              final todoModel = list2[index];
            return ListTile(
              title: Text(todoModel.title),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap:(){
                      FirebaseFirestore.instance.collection("todo")
                      .doc(todoModel.id).delete();
                      list2.removeAt(index);
                      setState(() {
                        
                      });
                  
                  
                    },
                    child: Icon(Icons.delete, color: Colors.red,)),
                        GestureDetector(
                    onTap:(){
                      FirebaseFirestore.instance.collection("todo")
                      .doc(todoModel.id).delete();
                      list2.removeAt(index);
                      setState(() {
                        
                      });
                  
                  
                    },
                    child: Icon(Icons.edit, color: Colors.green,)),
                  
                ],
                
              ),
                
                
            );
          }),
        )
      ],
    ),
    );
  }
}